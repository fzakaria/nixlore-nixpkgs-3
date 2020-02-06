From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: add nixos tests to passthru.tests
Date: Thu, 06 Feb 2020 22:39:10 +0000
Message-ID: <79390.rc376121974@nixpkgs.nixlore.dev>
In-Reply-To: <79390.patch.13b0a6eaf1b6@nixpkgs.nixlore.dev>
References: <79390@nixpkgs.nixlore.dev> <79390.patch.13b0a6eaf1b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79390#discussion_r376121974
X-GitHub-Login: worldofpeace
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

can we just `inherit (nixosTests) rsyslogd`?
