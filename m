From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: update 2.10.2 -> 2.11.1
Date: Tue, 04 Nov 2014 10:09:09 +0000
Message-ID: <4410.c61618029@nixpkgs.nixlore.dev>
In-Reply-To: <4410@nixpkgs.nixlore.dev>
References: <4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-61618029
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I do have a trivial fontconfig patch for that @edolstra's suggestion, but I think this order will be better: `$FONTCONFIG_FILE`, `/etc/fonts/2.11/fonts.conf`, `/etc/fonts/fonts.conf`. That way we will not need any variable defined, on nixos or non-nixos. Moreover we preserve the ability to override the config in wrappers by the same variable as specified upstream.

Against @edolstra's suggestion we lose the ability to have one environment for mixed 2.10 + 2.11 that need non-standard `fonts.conf` locations, but I don't think we have any use case for such a combination. (I can implement this if you agree.)
