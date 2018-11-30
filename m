From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS: ranlib timestamp resolution bugs break parallel builds?
Date: Fri, 30 Nov 2018 04:03:23 +0000
Message-ID: <51221.c443083810@nixpkgs.nixlore.dev>
In-Reply-To: <51221@nixpkgs.nixlore.dev>
References: <51221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51221#issuecomment-443083810
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started working on this but right now our build environment targets builds at macOS 10.10, which means utimensat is not available at build time :( Not completely sure how that can be fixed unfortunately, I know close to nothing about macOS.

If we targeted at 10.13 instead we could build against utimensat and make it optional at runtime through weak linking (thus keeping compat with < 10.13), however we then run the risk of having other software try to also use 10.13 exclusive functions without being as diligent about weak linking.
