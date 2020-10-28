From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound broken in Firefox 72 (ALSA)
Date: Wed, 28 Oct 2020 12:35:03 +0000
Message-ID: <79310.c717903432@nixpkgs.nixlore.dev>
In-Reply-To: <79310@nixpkgs.nixlore.dev>
References: <79310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79310#issuecomment-717903432
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's possible to apply the same fix without patching nixpkgs.
Since all the PR does is adding alsaLib to LD_LIBRARY_PATH, you could try to do that manually.
Try this, it seems to work for me:
```
LD_LIBRARY_PATH="$(nix-build '<nixpkgs>' -A alsaLib --no-out-link)/lib" firefox
```
