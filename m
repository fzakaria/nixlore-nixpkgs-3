From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: use ssh-keysign from PATH
Date: Thu, 25 Jul 2019 17:01:55 +0000
Message-ID: <63585.rc307403372@nixpkgs.nixlore.dev>
In-Reply-To: <63585.rc307396555@nixpkgs.nixlore.dev>
References: <63585@nixpkgs.nixlore.dev> <63585.rc307396555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63585#discussion_r307403372
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -5,6 +5,7 @@
>  , withGssapiPatches ? false
>  , kerberos
>  , linkOpenssl? true
> +, sshKeysignPath ? "/run/wrappers/bin/ssh-keysign"

I agree that we don't want a different openssh on NixOS.
