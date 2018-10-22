From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tomcat: add purifyOnStart option
Date: Mon, 22 Oct 2018 16:18:37 +0000
Message-ID: <44303.c431884305@nixpkgs.nixlore.dev>
In-Reply-To: <44303@nixpkgs.nixlore.dev>
References: <44303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44303#issuecomment-431884305
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvgoran @7c6f434c
I think all good, but only enable if `services.tomcat.purifyOnStart =
true;` is set (option to be created). Tomcat management is essentially
stateful (the whole startup script is an example of this madness) and so
many rely on this. For example, I have mutable webapp deploy to `webapps`
dir - after this PR my webapp would be removed on tomcat restart (I can't
put webapp into configuration.nix)

нд, 21 жовт. 2018 о 10:58 Michael Raskin <notifications@github.com> пише:

> Just in case — @danbst <https://github.com/danbst> do you want to comment
> on the list of directories to clean?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/44303#issuecomment-431647551>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAtWkbFmH5s6mdZADsJUjO6IECZMJg1Sks5unCkvgaJpZM4VqfSm>
> .
>
