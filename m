From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General problems with environment variable wrappers
Date: Tue, 30 Mar 2021 19:31:12 +0000
Message-ID: <60260.c810522280@nixpkgs.nixlore.dev>
In-Reply-To: <60260@nixpkgs.nixlore.dev>
References: <60260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60260#issuecomment-810522280
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small question: concerning problem 1, can we always know when the environment variable should be propagated to the child process or not? I guess sometimes we do want to propagate them to the child process (for example in a shell).

I'm also hijacking into this issue because of [this bug](https://github.com/NixOS/nixpkgs/issues/117781), which adds a 6th issue with wrappers:

6. `exec -a "$0" myscript` does not propagate `$0` when `myscript` is a script (i.e. not binary). This applies to bash scripts, python scripts, and more.

This is a problem because some programs (carla and NSM in my case) relies on the fact that `$0` is the name of the executable => when NSM tries to restart carla later (NSM is a session manager that can save states of programs), it tries to run `.carla-wrapped` instead of `carla`, which fails because `.carla-wrapped` is not available in the `PATH`. We can solve that issue for scripts by asking to the wrapper script to directly concatenate the environment-changing part and the script, but it means that we need one wrapper per language (python does not change environment variables like bash), and it does not solve anyway the points 1-5.

If we can get rid of wrappers, it would be really great (not sure how it is realistic). If it's not possible, I'm thinking (but I'm not an expert at all, so it may be complete non-sense), that there may be another solution: instead of setting the environment variables in a wrapper script, one may try to associate to any executable `mysoftware` a text file, say `.mysoftware_ENV` (or we can maybe be even simpler, by setting one such file per software, located maybe in `/nix/store/zzz-mysoftware-1.0/ENV`). This file could look like:
```
MYKEY=myvalue
```
Then, the idea would be to change slightly GLIBC in order to take care of that file: when a new file (say `/nix/store/zzz-mysoftware/bin/mysoftware`) is getting executed, the interpreter (say `/nix/store/aaa-glibc-bbb/lib/ld-linux-x86_64.so.2`) would pick the file `/nix/store/zzz-mysoftware/bin/.mysoftware_ENV` and/or `/nix/store/zzz-mysoftware-1.0/ENV`, load all the environment variables defined there, and finally run the rest of the program.

**Advantages:**
By writting our custom-GLIBC correctly, I guess we can basically solve problems 1,2,3,4 and 6:
- for 1, the trick would be to implement the loader to ensure that it adds on top of the default environment variables our variable defined in `ENV`.
- for 6 we need to ensure that execv also does the same thing when the executable is a script
Moreover, 5 may be easier to do for a user: the user may just say "I want a wrapper for QT and QTK", and nix could directly put the good variables in the common file `/nix/store/xxxx-mysoftware-1.0/ENV` for him (I guess).

**Drawbacks:**
Now, we have the problem that one need to modify and keep a fork of GLIBC. I'm not sure how realistic this is (maybe nixos already have its own GLIBC?), and if it is not too dangerous (in term of security: I guess our GLIBC would be less tested than the official one). It may also be hard to maintain, I'm not sure how stable GLIBC is. Moreover, since this part would become essential in Nix, one really need to make sure that enough people can maintain that fork in case the person that wrote the code is gone. It also have the problem that it may be a bit harder to debug since people outside nix may not be aware of our custom GLIBC.

On the other side, maintaining wrappers is also quite a nightmare, so maybe spending a bit more time in GLIBC, but less time in the wrappers could make sense. And if we are ready to maintain a different GLIBC, maybe we could even avoid the need to patch proprietary executables (except for changing the interpreter path), by directly asking to GLIBC to find the libraries in the good place depending on our `ENV` file?

**Mitigate the drawbacks:**
I'm also thinking that instead of writing a fork of GLIBC, one may start by just writing a simple custom `ld-linux` interpreter: this interpreter could just setup the environment variable accordingly, and then call the original `ld-linux` interpreter. I would say it is enough to solve 3,4,5,6 (and maybe 2). But this may not be enough to solve problem 1 since execv will propagate all the environment to the child. But it could be good enough to start.

Do you think it can work? Is it realistic, or just a nightmare to maintain? (either the fork, or the custom `ld-linux`)

-- EDIT --
Actually, I've a doubt: if the file is statistically linked, is does not even have any interpreter I guess... In that specific case I don't see how we can avoid an additional wrapper script. The advantage here however is that we can just use `exec -a` and it should work (but it won't solve point 1). Or it may be possible to turn a static elf into a dynamic elf to avoid wrappers ^^'
