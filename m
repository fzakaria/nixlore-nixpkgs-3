From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morty: init -> 0.2.0
Date: Sat, 17 Feb 2018 11:45:45 +0000
Message-ID: <34886.rc168919849@nixpkgs.nixlore.dev>
In-Reply-To: <34886.rc168847697@nixpkgs.nixlore.dev>
References: <34886@nixpkgs.nixlore.dev> <34886.rc168847697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34886#discussion_r168919849
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -576,6 +577,7 @@
>        mighttpd2 = 285;
>        hass = 286;
>        monero = 287;
> +      morty = 288;

What type of data does the service generate? Are you likely to transfer it across hosts & is it too expensive to fixup permissions at service start or do you need to refer to the uid before the uid/name mapping is established? If so, using a static uid may be appropriate. I'm happy to defer to your judgement regarding the service, I know nothing about it, but often static uids are used for no good reason and so the pattern propagates.
