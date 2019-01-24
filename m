From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 15:11:57 +0000
Message-ID: <54425.rc250644382@nixpkgs.nixlore.dev>
In-Reply-To: <54425@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250644382
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/default.nix b/pkgs/applications/version-management/sr-ht/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  srht = fakePython.pkgs.callPackage ./core.nix { inherit fetchNodeModules; };
> +in {
> +  builds = fakePython.pkgs.callPackage ./builds.nix { inherit srht; };
> +  dispatch = fakePython.pkgs.callPackage ./dispatch.nix { inherit srht; };
> +  git = fakePython.pkgs.callPackage ./git.nix { inherit srht; };
> +  lists = fakePython.pkgs.callPackage ./lists.nix { inherit srht; };
> +  man = fakePython.pkgs.callPackage ./man.nix { inherit srht; };
> +  meta = fakePython.pkgs.callPackage ./meta.nix { inherit srht; };

```suggestion
  meta = with python.pkgs; toPythonApplication meta-sr-ht;
```
