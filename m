From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: use ssh-keysign from PATH
Date: Thu, 25 Jul 2019 16:44:55 +0000
Message-ID: <63585.rc307396555@nixpkgs.nixlore.dev>
In-Reply-To: <63585.patch.9fe10288f019@nixpkgs.nixlore.dev>
References: <63585@nixpkgs.nixlore.dev> <63585.patch.9fe10288f019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63585#discussion_r307396555
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -5,6 +5,7 @@
>  , withGssapiPatches ? false
>  , kerberos
>  , linkOpenssl? true
> +, sshKeysignPath ? "/run/wrappers/bin/ssh-keysign"

I think this one should default to `null` and be passed in by the NixOS ssh module as an override.
That means non-nixos users get the current behaviour and NixOS users get the correct behaviour with the wrapper.
