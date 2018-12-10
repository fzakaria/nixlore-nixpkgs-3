From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notmuch fails to build on master
Date: Mon, 10 Dec 2018 10:55:51 +0000
Message-ID: <51822.c445774620@nixpkgs.nixlore.dev>
In-Reply-To: <51822@nixpkgs.nixlore.dev>
References: <51822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51822#issuecomment-445774620
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think only `afew` and `alot` inside nixpkgs use the python bindings, while we already pass python3Packages as `pythonPackages` into `pkgs/applications/networking/mailreaders/afew/default.nix`.

`alot` seems to support python 3 too, and will discontinue python 2 support for the next release.

@hedning can you pass python3 to notmuch, and to `alot` too (similar to how it's done with afew), and see if this works for you?
