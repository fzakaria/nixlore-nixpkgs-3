From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Files: can't show audio/video informations
Date: Sun, 30 Oct 2022 14:45:18 +0000
Message-ID: <53631.c1296276475@nixpkgs.nixlore.dev>
In-Reply-To: <53631@nixpkgs.nixlore.dev>
References: <53631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53631#issuecomment-1296276475
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with that is that now you can have multiple incompatible GStreamer versions loaded at the same time. GStreamer claims to be [ABI compatible](https://gstreamer.freedesktop.org/documentation/frequently-asked-questions/developing.html?gi-language=c#what-kind-of-versioning-scheme-does-gstreamer-use) but [accidental breakage can occur](https://abi-laboratory.pro/index.php?view=timeline&l=gstreamer). So I would rather prefer avoiding setting binary modules to load globally.
