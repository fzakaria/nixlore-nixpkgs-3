From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard-tools, wireguard-go: add update scripts, wireguard-go: 0.0.20181222 -> 0.0.20190517
Date: Sat, 01 Jun 2019 20:55:03 +0000
Message-ID: <62432.rc289618118@nixpkgs.nixlore.dev>
In-Reply-To: <62432.patch.9df70b05c404@nixpkgs.nixlore.dev>
References: <62432@nixpkgs.nixlore.dev> <62432.patch.9df70b05c404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62432#discussion_r289618118
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/deps.nix b/pkgs/tools/networking/wireguard-go/deps.nix
> @@ -1,30 +1,57 @@
>  # file generated from go.mod using vgo2nix (https://github.com/adisbladis/vgo2nix)
>  [
> +  {
> +    goPackagePath = "github.com/Microsoft/go-winio";
> +    fetch = {
> +      type = "git";
> +      url = "https://github.com/Microsoft/go-winio";

Looks like vgo2nix doesn't respect go.mod's replace operator. Shouldn't be an issue in this case, but it is notable.
