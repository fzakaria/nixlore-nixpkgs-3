From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: 3.0.14 -> 3.3.9 & fix build
Date: Sun, 01 Mar 2020 18:58:46 +0000
Message-ID: <81443.c593131927@nixpkgs.nixlore.dev>
In-Reply-To: <81443@nixpkgs.nixlore.dev>
References: <81443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81443#issuecomment-593131927
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tested on macOS 10.15 and it works! I left two questions in the review, however:
> 
> 1. What is `build-use-chroot` and where is it documented?
> 2. What is `sandboxProfile` and where is it documented?
> 
> These may help me fix other macOS derivations.

Creating pure derivations using sandboxing is definitely difficult for apps relying on Xcode but the main issue with Catalina was that:

> Nix has its default home directory under /private/var/empty. As a result, Xcode sets the build directory relative to this home directory. Since Mojave the user has no write permission in that directory and the build fails.

See the mentioned pull request [here](https://github.com/gnachman/iTerm2/pull/407#issue-327914480) on how you can solve that issue using the `-derivedDataPath` flag.
