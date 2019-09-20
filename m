From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/misc/cups/drivers: add brother mfcl3770cdw
Date: Fri, 20 Sep 2019 21:17:46 +0000
Message-ID: <55531.c533711903@nixpkgs.nixlore.dev>
In-Reply-To: <55531@nixpkgs.nixlore.dev>
References: <55531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55531#issuecomment-533711903
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this driver needs to follow the same form as `mfcl2740dwlpr`/`mfcl2740dwcupswrapper` and `mfcl8690cdwlpr`/`mfcl8690cdwcupswrapper`. If we later need to do the refactoring, we do it to all drivers at once.

Having said that, I see that the mentioned drivers set interpreter path in this way:
https://github.com/NixOS/nixpkgs/blob/d484f2b7fc0834a068e8ace851faa449a03963f5/pkgs/misc/cups/drivers/mfcl8690cdwlpr/default.nix#L34
https://github.com/NixOS/nixpkgs/blob/d484f2b7fc0834a068e8ace851faa449a03963f5/pkgs/misc/cups/drivers/mfcl8690cdwlpr/default.nix#L34
So I believe that solving issue raised in https://github.com/NixOS/nixpkgs/pull/55531#discussion_r257425117 is not required to merge this PR.

I propose we do the simple refactoring and merge this.
