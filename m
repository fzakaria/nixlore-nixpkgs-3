From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmonad: Cannot use xmonad-contrib on NixOS.
Date: Tue, 05 Sep 2017 22:22:03 +0000
Message-ID: <22381.c327320372@nixpkgs.nixlore.dev>
In-Reply-To: <22381@nixpkgs.nixlore.dev>
References: <22381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22381#issuecomment-327320372
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saw a similar issue, #23545. Basically, if you have xmonad pulled in by another package, it may cause this. Removing xmonad from environment.systemPackages fixed the issue in my case. Let us know if this is the cause of your case. I'm curious why this is, and if we can either fix the problem or give an error message.
