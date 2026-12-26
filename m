From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: fix build with rust 1.100
Date: Sat, 26 Dec 2026 10:24:18 +0000
Message-ID: <607488.rc5060035729@nixpkgs.nixlore.dev>
In-Reply-To: <607488.rc5059737139@nixpkgs.nixlore.dev>
References: <607488@nixpkgs.nixlore.dev> <607488.rc5059737139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607488#discussion_r5060035729
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -52,6 +52,11 @@ rustPlatform.buildRustPackage {
>  
>    cargoHash = "sha256-1qLE1UeP2i0xaOGLniZzdjIkBbme6rctGfcO9Kfoh5E=";
>  
> +  patches = [
> +    # Fix build with rust ≥1.100: https://gitlab.com/veloren/veloren/-/merge_requests/5492

MR 5492 is not merged yet, so the MR could be rebased and the commit garbage-collected. pkgs/README.md, "Vendoring patches", recommends a .patch in that case: https://github.com/NixOS/nixpkgs/blob/68e1884a72066a73c26ece9adc563b002812e0b8/pkgs/README.md?plain=1#L651-L662

I'm fine either way, the patch is trivial. The commit URL would probably keep working after a rebase, but it's not guaranteed.
