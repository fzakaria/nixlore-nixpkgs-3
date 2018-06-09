From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa: setup mirrors for src downloads
Date: Sat, 09 Jun 2018 16:50:43 +0000
Message-ID: <41761.rc194233340@nixpkgs.nixlore.dev>
In-Reply-To: <41761.patch.9a8f281e4d7a@nixpkgs.nixlore.dev>
References: <41761@nixpkgs.nixlore.dev> <41761.patch.9a8f281e4d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41761#discussion_r194233340
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -405,4 +405,12 @@ rec {
>      http://repo1.maven.org/maven2/
>      http://central.maven.org/maven2/
>    ];
> +
> +  # Alsa Project
> +  alsa = [
> +     ftp://ftp.alsa-project.org/pub/
> +     http://alsa.cybermirror.org/

For what it's worth, this one is not listed on the upstream project page:
http://alsa-project.org/main/index.php/Download

and it appears to be "temporarily down for maintenance and will be back shortly":
http://alsa.cybermirror.org/

It's also worth noting that many enterprise firewalls and system configurations are generally more suspicious / less tolerant of FTP traffic than HTTP traffic, and may block it entirely for security considerations.  Whenever possible it's nice to provide some HTTP alternatives!
