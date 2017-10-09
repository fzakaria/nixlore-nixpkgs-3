From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: added new patch data-dirs-from-nix-profiles.patch
Date: Mon, 09 Oct 2017 20:34:00 +0000
Message-ID: <30234.rc143570211@nixpkgs.nixlore.dev>
In-Reply-To: <30234.rc143518750@nixpkgs.nixlore.dev>
References: <30234@nixpkgs.nixlore.dev> <30234.rc143518750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30234#discussion_r143570211
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/default.nix b/pkgs/development/libraries/aspell/default.nix
> @@ -10,6 +10,7 @@ stdenv.mkDerivation rec {
> 
>    patchPhase = ''
>      patch interfaces/cc/aspell.h < ${./clang.patch}
> +    patch -p1 < ${./data-dirs-from-nix-profiles.patch}

[This condition](https://github.com/deedrah/nixpkgs/blob/f3859bfcb81a9bdefc2d536f577164418f3c7071/pkgs/development/libraries/aspell/data-dirs-from-nix-profiles.patch#L17) ensure that whenever `ASPELL_CONF` contains `data-dir` or `dict-dir`, `NIX_PROFILES` is ignored.


I have tested that `aspellWithDicts` behaves as it should with this patch.

I don't think another variable is needed, but adding new parameter for the derivation like `searchNixProfiles` for safety would be OK.
