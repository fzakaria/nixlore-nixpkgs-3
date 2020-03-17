From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor Browser: can't play audio/video streams
Date: Tue, 17 Mar 2020 20:21:38 +0000
Message-ID: <82597.c600278459@nixpkgs.nixlore.dev>
In-Reply-To: <82597@nixpkgs.nixlore.dev>
References: <82597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82597#issuecomment-600278459
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By using https://nixos.org/nixos/nix-pills/nixpkgs-overriding-packages.html I figured that you can manually override the package like this:
```
:l <nixpkgs>
:b tor-browser-bundle-bin.override { mediaSupport = true; }
```
The Tor Browser appears to work fine with this adjustment, and it's still relatively safe because NoScript blocks multimedia by default as well.
So I suggest that `mediaSupport` be changed to `true` by default.
