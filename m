From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Gitlab and provide a NixOS module to host it
Date: Sun, 02 Nov 2014 13:28:32 +0000
Message-ID: <2745.c61406463@nixpkgs.nixlore.dev>
In-Reply-To: <2745@nixpkgs.nixlore.dev>
References: <2745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2745#issuecomment-61406463
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cheers. I'm still fixing actual pushing - there's a non-trivial amount of weird interactions. The stack is designed around running in the git-cloned directory and being allowed to write locally. I had to replace a lot of path-relative loads with ENV['GITLAB_...'] which then have to be patched through in various places.

Right now I'm stuck on gitlab-shell clearing the environment that I set up carefully in other places like so: 

```
    Kernel::exec({'PATH' => ENV['PATH'], 'LD_LIBRARY_PATH' => ENV['LD_LIBRARY_PATH'], 'GL_ID' => ENV['GL_ID']}, *args, unsetenv_others: true)
```

I'll probably just patch that line to keep the necessary environment around.
