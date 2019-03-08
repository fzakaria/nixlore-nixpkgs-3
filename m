From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-vint: Fix
Date: Fri, 08 Mar 2019 21:21:52 +0000
Message-ID: <57090.rc263934179@nixpkgs.nixlore.dev>
In-Reply-To: <57090.patch.55be7ae9d538@nixpkgs.nixlore.dev>
References: <57090@nixpkgs.nixlore.dev> <57090.patch.55be7ae9d538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57090#discussion_r263934179
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vim-vint/default.nix b/pkgs/development/tools/vim-vint/default.nix
> @@ -19,8 +19,8 @@ buildPythonApplication rec {
>    # Prevent setup.py from adding dependencies in run-time and insisting on specific package versions
>    patchPhase = ''

This is better to be
```suggestion
  postPatch = ''
```
