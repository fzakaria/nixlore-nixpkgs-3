From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.hardware.onlykey configuration option
Date: Fri, 23 Oct 2020 16:46:18 +0000
Message-ID: <33794.c715454504@nixpkgs.nixlore.dev>
In-Reply-To: <33794@nixpkgs.nixlore.dev>
References: <33794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33794#issuecomment-715454504
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed the onlykey now has a different vendor and product id, so the current udev rule doesn't work. https://docs.crp.to/linux.html

By looking at the commit history of the official onlykey udev rule, I see that the version of this PR was kept from May 14 2018 to Nov 12 2018, so only for 6 months.
https://github.com/trustcrypto/trustcrypto.github.io/commits/master/49-onlykey.rules
Some days later, onlykey released a firmware update:
https://crp.to/2018/11/onlykey-beta-7-release-blockchains-bootloaders-and-better-onlykey-experience/, probably changing the product id.

Users can upgrade their onlykey by using the official app. I think they even get a notification, so the users who bought the onlykey from May 14 to Nov 12 2018 probably have already upgraded by now.
Considering all of this, I think it's pretty safe to do another PR to use the new vendor and product id.
