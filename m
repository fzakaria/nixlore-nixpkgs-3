From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 23:20:56 +0000
Message-ID: <48066.rc223523077@nixpkgs.nixlore.dev>
In-Reply-To: <48066.patch.956e3bf07b5e@nixpkgs.nixlore.dev>
References: <48066@nixpkgs.nixlore.dev> <48066.patch.956e3bf07b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48066#discussion_r223523077
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -202,6 +202,7 @@ mapAliases ({
>    openssh_with_kerberos = openssh; # added 2018-01-28
>    owncloudclient = owncloud-client;  # added 2016-08
>    p11_kit = p11-kit; # added 2018-02-25
> +  parquet-cpp = arrow-cpp; # added 2018-09-08

This alias doesn't seem to be too useful. Say I have an override like
```
  arrow-cpp = self.arrow-cpp.override { xxx=yyy; };
  parquet-cpp = self.parquet-cpp.override { inherit (self) arrow-cpp; };
```
I will now get an error:
```
anonymous function at arrow-cpp/default.nix:1:1 called with unexpected argument 'arrow-cpp', at nixpkgs/lib/customisation.nix:74:12
```
