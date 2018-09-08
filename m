From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Sat, 08 Sep 2018 19:10:15 +0000
Message-ID: <38991.c419666184@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419666184
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

> AFAIK the only consequence of this issue is not having locales, which doesn't sound too critical if it happens

Unfortunately there are applications that will just not work. I ran into this issue because I wanted to get `kitty` from nixpkgs-unstable working on a system based on nixpkgs-stable. That resulted in an error. Apparently there are more python applications that will not be able to start due to this 'bug'/'annoyance'.

I'd think that people who have applications installed using `nix-env` (like the manual still prescribes) and they upgrade their system, some applications will break. In my case my graphical terminal would break until I update the channels of my local user.

You can see here that the same error appears for other applications as well (`ktile`, `khard`): https://github.com/NixOS/nixpkgs/issues/41784


What would be a good workaround for this? It seems glibcLocale upgrades is a recurring problem. Should applications statically link to `glibcLocale`? Or should we set `LOCALE_ARCHIVE_2_27` and `LOCALE_ARCHIVE_2_11` by default to the right versions of the glibcLocale package?
