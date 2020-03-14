From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmh: init at 0.4
Date: Sat, 14 Mar 2020 17:59:23 +0000
Message-ID: <75312.rc392606922@nixpkgs.nixlore.dev>
In-Reply-To: <75312.patch.b1c71ebe2b6a@nixpkgs.nixlore.dev>
References: <75312@nixpkgs.nixlore.dev> <75312.patch.b1c71ebe2b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75312#discussion_r392606922
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchurl, ncurses, autoreconfHook, flex }:
> +let rev = "431604647f89d5aac7b199a7883e98e56e4ccf9e";

To put my 2 cents, I prefer to not use a `let`-`in` for such a trivial variable, so I'd just put it straight in `src`. Moreover, Although their git server is slow, I'd use `fetchgit` never the less. 1 example of an advantage to that is that It'll be easier to switch to a different git server if `fetchgit` is used. It's also possible that in the future all derivations with sources using `fetchgit`, will be automatically updated once a new tag was set. There are plans for making our main updater bot @r-ryantm do that.
