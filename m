From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btpd: init at 0.16, add module
Date: Tue, 14 May 2019 00:52:53 +0000
Message-ID: <56279.rc283589908@nixpkgs.nixlore.dev>
In-Reply-To: <56279.rc282719612@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev> <56279.rc282719612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279#discussion_r283589908
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -340,6 +340,7 @@
>        cockroachdb = 313;
>        zoneminder = 314;
>        paperless = 315;
> +      btpd = 316;

Remove this line and remove the line in your module that assigns the uid/gid, which means it'll be set to `null`, the default value.
