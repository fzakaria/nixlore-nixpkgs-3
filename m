From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid using aliases, disallow aliases in release
Date: Thu, 19 Jul 2018 01:24:44 +0000
Message-ID: <43692.rc203578759@nixpkgs.nixlore.dev>
In-Reply-To: <43692.rc203286922@nixpkgs.nixlore.dev>
References: <43692@nixpkgs.nixlore.dev> <43692.rc203286922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43692#discussion_r203578759
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -75,8 +75,6 @@ mapAliases ({
>    devicemapper = lvm2; # added 2018-04-25
>    digikam5 = digikam; # added 2017-02-18
>    dmtx = dmtx-utils; # added 2018-04-25
> -  docbook5_xsl = docbook_xsl_ns; # added 2018-04-25

Yes mostly. But a few are used so extensively it didn't seem worth it to rewrite them all here (```lzma = xz```, ```udev = systemd```). Others were a little bit questionable aliases in the first place (```mysql = mariadb```,```kerberos = libkrb5```).
