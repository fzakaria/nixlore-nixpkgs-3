From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel fails to build java-tutorial project
Date: Fri, 04 Oct 2019 20:15:29 +0000
Message-ID: <70219.c538544870@nixpkgs.nixlore.dev>
In-Reply-To: <70219@nixpkgs.nixlore.dev>
References: <70219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70219#issuecomment-538544870
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm with @uri-canva that it'd be a slippery slope.  It'd be nicest if it could have a general failure message like:

```
$ bazel build ...
Error: the WORKSPACE and/or BUILD files you're trying to execute rely on tooling
that's normally obtained from the $PATH and/or downloaded from the network

Since neither of these works reliably on NixOS, we recommend you modify your build
to embed nix-based build tools, as in https://github.com/tweag/rules_nixpkgs.

If that's not an option, pass `--allow-impure-from-path` and use `nix-shell`
to manage the versions of build tools available in $PATH

tools needed:
  openjdk_8
```

I'm probably horribly butchering the Bazel terminology for things, but hopefully you get the idea.
