From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: reload or restart machines on config change
Date: Tue, 07 Apr 2020 13:59:04 +0000
Message-ID: <84608.rc404830983@nixpkgs.nixlore.dev>
In-Reply-To: <84608.patch.09a99d2f0c12@nixpkgs.nixlore.dev>
References: <84608@nixpkgs.nixlore.dev> <84608.patch.09a99d2f0c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84608#discussion_r404830983
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
> @@ -44,6 +44,23 @@ let
>  
>    instanceOptions = {
>      options = sharedOptions // {
> +      restartOnChange = mkOption {
> +        default = true;

Would it be better to make this `false` by default as well?
