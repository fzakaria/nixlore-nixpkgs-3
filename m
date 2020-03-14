From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmh: init at 0.4
Date: Sat, 14 Mar 2020 18:01:07 +0000
Message-ID: <75312.rc392607053@nixpkgs.nixlore.dev>
In-Reply-To: <75312.patch.b1c71ebe2b6a@nixpkgs.nixlore.dev>
References: <75312@nixpkgs.nixlore.dev> <75312.patch.b1c71ebe2b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75312#discussion_r392607053
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchurl, ncurses, autoreconfHook, flex }:

Continuing from @alyssais 's comment,

```suggestion
{ stdenv, fetchurl, ncurses, autoreconfHook, flex }:

```

Personally, I prefer:

```suggestion
{ stdenv
, fetchurl
, ncurses
, autoreconfHook
, flex
}:

```

With this ^, diffs look much better if dependencies are changed.
