From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jrnl: support journal encryption by default
Date: Thu, 31 Aug 2017 20:11:34 +0000
Message-ID: <28750.rc136436836@nixpkgs.nixlore.dev>
In-Reply-To: <28750.patch.bb8c81d0553c@nixpkgs.nixlore.dev>
References: <28750@nixpkgs.nixlore.dev> <28750.patch.bb8c81d0553c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28750#discussion_r136436836
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11612,7 +11613,7 @@ in {
>      propagatedBuildInputs = with self; [
>        pytz six tzlocal keyring argparse dateutil_1_5
>        parsedatetime
> -    ];
> +    ] ++ optional (supportEncryption) [ pycrypto ];

I think you can even just skip the option. It can be easily disabled by using `overrideDerivation`.
