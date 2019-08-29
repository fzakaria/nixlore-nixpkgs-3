From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fontconfig: Allow setting default emoji font
Date: Thu, 29 Aug 2019 03:19:11 +0000
Message-ID: <67667.r281201059@nixpkgs.nixlore.dev>
In-Reply-To: <67667@nixpkgs.nixlore.dev>
References: <67667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67667#pullrequestreview-281201059
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested using #67522 which adds the noto font default for gnome3 and the following configuration
```
fonts.fonts = [ pkgs.joypixels ];
fonts.fontconfig.defaultFonts.emoji = ["JoyPixels"];
```
(note penultimate has to be disabled for this to work properly)

And `fc-match --verbose "Emoji"` shows that `JoyPixels` was matched. :heavy_check_mark:

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
