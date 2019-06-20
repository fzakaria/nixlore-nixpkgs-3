From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: use ssh-keysign from PATH
Date: Thu, 20 Jun 2019 22:05:00 +0000
Message-ID: <63585.rc296031551@nixpkgs.nixlore.dev>
In-Reply-To: <63585.patch.9fe10288f019@nixpkgs.nixlore.dev>
References: <63585@nixpkgs.nixlore.dev> <63585.patch.9fe10288f019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63585#discussion_r296031551
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -87,6 +87,8 @@ stdenv.mkDerivation rec {
>      ++ optional stdenv.isDarwin "--disable-libutil"
>      ++ optional (!linkOpenssl) "--without-openssl";
>  
> +  buildFlags = [ "SSH_KEYSIGN=/run/wrappers/bin/ssh-keysign" ];

Can we just do SSH_KEYSIGN=ssh-keysign? Non-NixOS users will not have this directory
