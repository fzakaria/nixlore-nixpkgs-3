From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi-ffmpeg-codecs build fails
Date: Sat, 28 Apr 2018 08:58:26 +0000
Message-ID: <39590.c385154780@nixpkgs.nixlore.dev>
In-Reply-To: <39590@nixpkgs.nixlore.dev>
References: <39590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39590#issuecomment-385154780
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I tried bluntly update the chromium source where codecs stored.

This is the right approach, but you'll also have to remove the old patches and check whether you need any newer [patches from the main chromium derivation](https://github.com/NixOS/nixpkgs/blob/6078f01969e8e704f44965a97730f95634887ca2/pkgs/applications/networking/browsers/chromium/common.nix#L140-L161). The patches used by the [AUR package](https://aur.archlinux.org/packages/vivaldi-ffmpeg-codecs/) are usually a good starting point.
