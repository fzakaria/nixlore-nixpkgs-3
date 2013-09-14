From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fhs-chrootenv: XDG_RUNTIME_DIR needed for pulseaudio
Date: Sat, 14 Sep 2013 09:17:01 +0000
Message-ID: <962.c24441491@nixpkgs.nixlore.dev>
In-Reply-To: <962@nixpkgs.nixlore.dev>
References: <962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/962#issuecomment-24441491
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the build-fhs-chrootenv, but in the future we could run this in
linux container and use systemd nspawn to start it. If systemd's nspawn is
going to support user namespaces you could even run without your rootfs
being root and only setuid set on nspawn. And you would't need that much
code, because linux cointainers basiclly do what you did only in more
secure manner.

On Sat, Sep 14, 2013 at 11:03 AM, Aristid Breitkreuz <
notifications@github.com> wrote:

> @edolstra https://github.com/edolstra
> http://sandervanderburg.blogspot.nl/2013/09/composing-fhs-compatible-chroot.html:)
>
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/962#issuecomment-24440964
> .
