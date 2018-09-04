From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch --upgrade` over ssh may put system into an unusable state
Date: Tue, 04 Sep 2018 18:50:24 +0000
Message-ID: <39118.c418477704@nixpkgs.nixlore.dev>
In-Reply-To: <39118@nixpkgs.nixlore.dev>
References: <39118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39118#issuecomment-418477704
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagisa In the meantime, you can probably just do `alias nixos-rebuild="systemd-run -t --wait /run/current-system/sw/bin/nixos-rebuild"`. I *believe* that should be resilient to this kind of failure.
