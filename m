From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: include curl plugin by default
Date: Fri, 27 Apr 2018 07:56:47 +0000
Message-ID: <39506.c384895243@nixpkgs.nixlore.dev>
In-Reply-To: <39506@nixpkgs.nixlore.dev>
References: <39506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39506#issuecomment-384895243
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://wiki.strongswan.org/projects/strongswan/wiki/Curl, you either need to pass `--enable-openssl` or `--enable-gcrypt` depending on which crypto backend curl is using. 

How can we detect which crypto backend curl is using? I see the curl derivation is putting `sslSupport` in its `passthru`:

https://github.com/NixOS/nixpkgs/blob/136403655c15b830fff4f58fd90b3e1478c7ba30/pkgs/tools/networking/curl/default.nix

Maybe we could put `gnutlsSupport` there as well and check for it in the strongswan derivation.
