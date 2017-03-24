From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: 13.12 -> 16.01
Date: Fri, 24 Mar 2017 16:17:12 +0000
Message-ID: <24074.c289069435@nixpkgs.nixlore.dev>
In-Reply-To: <24074@nixpkgs.nixlore.dev>
References: <24074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24074#issuecomment-289069435
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wasn't sure if libtool was a build only dep or needed by run

Sent from my iphone

On Mar 24, 2017, 10:24 AM -0500, Michael Raskin <notifications@github.com>, wrote:
>
> @7c6f434c commented on this pull request.
>
>
> In pkgs/applications/editors/codeblocks/default.nix (https://github.com/NixOS/nixpkgs/pull/24074#discussion_r107928762):
>
> > }; - buildInputs = [ automake autoconf libtool pkgconfig file zip wxGTK gtk2 ] + nativeBuildInputs = [ autoreconfHook pkgconfig ]; + buildInputs = [ libtool file zip wxGTK gtk2 ]
>
> Are zip and libtool (and file) used by the installed application?
>
>
> Intuitively I feel like they should be build-time-only dependencies used by the build system on the host (so, nativeBuildInputs), but I may be wrong.
>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub (https://github.com/NixOS/nixpkgs/pull/24074#pullrequestreview-28932635), or mute the thread (https://github.com/notifications/unsubscribe-auth/AAHL72wpENMMMCUazn71OEpiJeL7UfrXks5ro-BEgaJpZM4Mh3TV).
>
>
>
