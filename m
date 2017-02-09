From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compilers/ghcjs/base.nix: Take ghcjsNodePkgs as argument
Date: Thu, 09 Feb 2017 19:11:00 +0000
Message-ID: <22574.c278741540@nixpkgs.nixlore.dev>
In-Reply-To: <22574@nixpkgs.nixlore.dev>
References: <22574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22574#issuecomment-278741540
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that (kind of) clarifies the behavior. I always find working with paths in Nix confusing.

> Anyway, why are you using pkgs.path in the first place? I don’t see any reason to use that, basically ever. I didn’t even know it exists (<nixpkgs> should be the same thing).

`<nixpkgs>` points to whatever `nixpkgs` is specified in `NIX_PATH` or similar, but I'm not using that mechanism to find `nixpkgs`, I only use `<nixpkgs>` to bootstrap a known-to-work-with-my-project `nixpkgs` version I'm downloading with `fetchFromGitHub`. This works quite fine, and using `<nixpkgs>` would be very undesirable in my case.
