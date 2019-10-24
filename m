From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building open-vm-tools fails with error: Deprecated pre-processor symbol [-Werror]
Date: Thu, 24 Oct 2019 13:47:44 +0000
Message-ID: <71311.c545926369@nixpkgs.nixlore.dev>
In-Reply-To: <71311@nixpkgs.nixlore.dev>
References: <71311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71311#issuecomment-545926369
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used the cflag to ignore deprecation warnings for glib in the meantime https://github.com/NixOS/nixpkgs/commit/8f3297fbf25cf4cfbe2c2abefe61df56324fe85f.

You can apply the same effects of the aforementioned diff like
```
open-vm-tools = super.open-vm-tools.overrideAttrs (oldAttrs: {
   NIX_CFLAGS_COMPILE = [ "-DGLIB_DISABLE_DEPRECATION_WARNINGS" ];
});
```
in an overlay.
