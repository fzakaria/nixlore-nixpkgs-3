From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: loader: added generic config.boot.loader.timeout option
Date: Wed, 28 Jan 2015 15:07:03 +0000
Message-ID: <5772.c71849238@nixpkgs.nixlore.dev>
In-Reply-To: <5772@nixpkgs.nixlore.dev>
References: <5772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5772#issuecomment-71849238
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gummiboot.timeout` seems to behave differently than described. I tried to set it to `null`, `-1` and `0`, but all of these resulted in the menu being skipped instead of shown indefinitely. I'm not entirely sure why, because the code http://cgit.freedesktop.org/gummiboot/tree/src/efi/gummiboot.c#n583 seems to suggest otherwise. Anyway, Lethalman suggested this was another issue entirely, so will not be fixed here.
