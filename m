From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: fix interaction with dovecot-2.3.1
Date: Mon, 18 Jun 2018 10:02:34 +0000
Message-ID: <42139.rc196025020@nixpkgs.nixlore.dev>
In-Reply-To: <42139.patch.c068e1ca9af3@nixpkgs.nixlore.dev>
References: <42139@nixpkgs.nixlore.dev> <42139.patch.c068e1ca9af3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42139#discussion_r196025020
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/opensmtpd/default.nix b/pkgs/servers/mail/opensmtpd/default.nix
> @@ -23,7 +23,7 @@ else stdenv.mkDerivation rec {
>      sha256 = "291881862888655565e8bbe3cfb743310f5dc0edb6fd28a889a9a547ad767a81";
>    };
>  
> -  patches = [ ./proc_path.diff ];
> +  patches = [ ./proc_path.diff ./return-path-fix.diff ];

Can be fetchpatch used here? Then it is more obvious that we can remove this patch in the next version.
