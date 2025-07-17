From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Thu, 17 Jul 2025 07:35:40 +0000
Message-ID: <8567.c3082951208@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-3082951208
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make [the trick I'm pulling with NIX_PREFETCH_GIT_CHECKOUT_HOOK in my Nix/Git CI tests](https://github.com/me-and/nix-git-ci/blob/e031c19db5c79b7488ce4e3c787cc4de46acf7ed/git.nix#L198) into a hook that's more readily exposed and usable.
>
> That would effectively provide a space to run arbitrary code after checking out the repository, but before removing the .git directory or computing the FOD hash. That would cover all the use cases I'm aware of for leaveDotGit.

That's a cool and simple enough idea. I guess to have a working & practical solution we would need to have a way to fake git commands in, e.g., the build phase of the derivation, otherwise it means that we need to manually patch the code which may be quite unpractical as it requires more maintenance and may be impossible to do when git commands are executed by pre-build binaries. This fake git command could read its argument from a file created in your `NIX_PREFETCH_GIT_CHECKOUT_HOOK` hook. The user could provide to this hook a list of commands to cache, like `git rev-parse HEAD`, then we would save the stdout/stderr/return status of the command inside a file (e.g. binary json…), and in the build phase, we would create a fake `git` binary that checks if its inputs are contained in the binary json file, if so it returns the stdout/stderr/status code, if not it forwards the argument to the original git command.

I'm also thinking that this may even be helpful to deal with derivations that try to download stuff during the build phase (e.g. some npm packages…), so a user could say "cache `curl https://foo.com/mybinary`" the same way we would cache `git rev-parse HEAD`. To support commands that download new files like `wget`, we can improve the binary json format to also include creation of files.
