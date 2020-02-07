From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: add nixos tests to passthru.tests
Date: Fri, 07 Feb 2020 10:41:42 +0000
Message-ID: <79390.rc376325766@nixpkgs.nixlore.dev>
In-Reply-To: <79390.rc376121974@nixpkgs.nixlore.dev>
References: <79390@nixpkgs.nixlore.dev> <79390.rc376121974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79390#discussion_r376325766
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/rsyslog/default.nix b/pkgs/tools/system/rsyslog/default.nix
> @@ -103,6 +104,10 @@ stdenv.mkDerivation rec {
>      (mkFlag true                      "generate-man-pages")
>    ];
>  
> +  passthru.tests = {
> +    nixos-rsyslogd = nixosTests.rsyslogd;

I prefer the attribute names to be a bit more descriptive, especially when using tab completion.
