From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home directory for user root on Hydra/Linux seems to be /build
Date: Sat, 16 Sep 2017 08:29:58 +0000
Message-ID: <29443.c329954753@nixpkgs.nixlore.dev>
In-Reply-To: <29443@nixpkgs.nixlore.dev>
References: <29443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29443#issuecomment-329954753
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to bring that out of that initial PR.

Ok I see thanks for finding it.
Is it possible to get _settings.sandboxBuildDir_ from within the derivation? This way I could easily substitute/patch the unittest properly without needing to remove it entirely.

The primary question for this issue still holds though. Why is it needed to use /build instead of /root for user root?

@edolstra You mention in NixOS/nix@eba840c that the directory shouldn't be world writeable and I see why but wouldn't it be possible to separate the home dir of the user root from the build dir?
