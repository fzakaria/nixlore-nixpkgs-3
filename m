From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Wed, 22 Apr 2020 19:28:51 +0000
Message-ID: <84117.c617983911@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-617983911
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adressed review comments. I've noticed you're using `mkDerivation` instead of `wrapQtAppsHook`, is that prefered? I just did this based off of [this wiki page.](https://nixos.wiki/wiki/Qt)

I based my work off the Citra emulator package, which I'm familiar with. Both emulators originated from the same development team so I figured there's probably a lot of similarities between the two and it would be a good place to start.

On the [nixpkgs manual](https://nixos.org/nixpkgs/manual/) it states: 

> Locating runtime dependencies.  Qt applications need to be wrapped to find runtime dependencies. If you cannot use mkDerivation or mkDerivationWith above, include wrapQtAppsHook in nativeBuildInputs

So it sounds like you can use either, but `mkDerivation` is preferred.
