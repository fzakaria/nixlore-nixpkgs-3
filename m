From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use Fedora's PulseAudio configuration
Date: Mon, 20 May 2019 12:20:08 +0000
Message-ID: <61746.c493962989@nixpkgs.nixlore.dev>
In-Reply-To: <61746@nixpkgs.nixlore.dev>
References: <61746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61746#issuecomment-493962989
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's true, I only found mentions of this fix in Debian mailing list and ArchWiki (as mentioned in a comment) and this was for Bluetooth, I needed to extend it to fix network support too.

As for whether we should fix this: I feel we should because first mentions of this bug are several years old [1] and I don't see any actual movement there. Meanwhile PulseAudio networking doesn't work at all with GDM so if we have a known fix we should provide it for our users. Finally it's non-trivial for someone to fix it in their configuration using e.g. steps from ArchWiki because we are so different.

1: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=805414

On May 20, 2019 3:00:59 PM GMT+03:00, worldofpeace <notifications@github.com> wrote:
>I'm not sure if we should have this *fix* in nixpkgs.
>
>There's lots of reports of issues with GDM and Pulseaudio upstream and
>it's of my opinion that this is
>where they should be resolved.
>
>* https://gitlab.gnome.org/GNOME/gdm/issues/487
>* https://gitlab.freedesktop.org/pulseaudio/pulseaudio/issues/673
>* https://gitlab.gnome.org/GNOME/gdm/issues/486
>* https://gitlab.gnome.org/GNOME/gdm/issues/485
>* https://gitlab.freedesktop.org/pulseaudio/pulseaudio/issues/667
>
>Note that this actual fix, while documented in distro's wikis, I
>couldn't find it actually being implemented.
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/61746#issuecomment-493956980

--
Nikolay.
