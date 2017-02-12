From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirrel-sql: init at 3.7.1
Date: Sun, 12 Feb 2017 20:14:42 +0000
Message-ID: <22426.c279244986@nixpkgs.nixlore.dev>
In-Reply-To: <22426@nixpkgs.nixlore.dev>
References: <22426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22426#issuecomment-279244986
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed, but it seems this is not a problem with Squirrel directly, but instead an issue with Nix's JRE under Ubuntu.  You can see the same issue of missing characters with:

    (check out Nixpkgs master)
    $ nix-build . -A jre -o jre
    $ jre-jre/bin/policytool

The contents of the File menu, and the Remove Policy Entry button, are missing a bunch of letters (in what appears to be the default Ubuntu sans-serif font).

(Ubuntu 16.04.1 x86_64, Nix 1.11.6, Nixpkgs 2dba30af.)
