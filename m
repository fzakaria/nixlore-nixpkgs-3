From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Sun, 27 Jan 2019 18:05:39 +0000
Message-ID: <54707.c457940113@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-457940113
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's actually `/tmp` that is filled up. It goes up to 95% and then the build fails.

It would be helpful if it fails directly with a meaningful error message like @memberbetty suggested.

```
tar: firefox-60.4.0/layout/reftests/w3c-css/received/css-writing-modes/support/swatch-olive.png: Cannot write: No space left on device
tar: firefox-60.4.0/layout/reftests/w3c-css/received/css-writing-modes/support/mplus-1p-regular.woff: Cannot write: No space left on device
builder for '/nix/store/6qj2wsgnpp85ip00mnmcp68bihx7asrg-spidermonkey-38.8.0.drv' failed with exit code 2
note: build failure may have been caused by lack of free disk space
```
