From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools always copies closure content to root of image
Date: Mon, 25 Feb 2019 08:16:10 +0000
Message-ID: <23966.c466912291@nixpkgs.nixlore.dev>
In-Reply-To: <23966@nixpkgs.nixlore.dev>
References: <23966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23966#issuecomment-466912291
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not all closure files are copied to the root of the container, but only the paths specified in the `contents` atttribute, ie. the dependencies of these paths are not copied to `/`.

So, if you need to create your own root layout, you can create a derivation that symlinks some paths to your custom destinations and only put this derivation into the `contents` list.

I close this issue since I think we can address this need by creating a custom derivation. Moreover, the issue title is actually wrong ;)
But feel free to reopen it if you disagree!
