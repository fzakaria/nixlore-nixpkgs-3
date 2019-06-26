From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: use ssh-keysign from PATH
Date: Wed, 26 Jun 2019 15:59:29 +0000
Message-ID: <63585.rc297745809@nixpkgs.nixlore.dev>
In-Reply-To: <63585.rc296031551@nixpkgs.nixlore.dev>
References: <63585@nixpkgs.nixlore.dev> <63585.rc296031551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63585#discussion_r297745809
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -87,6 +87,8 @@ stdenv.mkDerivation rec {
>      ++ optional stdenv.isDarwin "--disable-libutil"
>      ++ optional (!linkOpenssl) "--without-openssl";
>  
> +  buildFlags = [ "SSH_KEYSIGN=/run/wrappers/bin/ssh-keysign" ];

> Are there security implications to either approach? Nothing bad would happen if a malicious ssh-keysign was in PATH, right?

I don't *think* so. As far as I understand, it would be roughly analogous to having a rogue `SSH_AUTH_SOCK`. But we would certainly be deviating from what OpenSSH does on any other platform, and I'm somewhat reluctant to do so.

> Nit: should be sshKeysignPath to match the build flag. Also should make sure to expose it as a passthru.

ACK! Patch amendment coming up.
