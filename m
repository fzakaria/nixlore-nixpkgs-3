From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Harden stdenv in two misc ways
Date: Wed, 19 Jul 2017 15:38:36 +0000
Message-ID: <27215.c316427159@nixpkgs.nixlore.dev>
In-Reply-To: <27215@nixpkgs.nixlore.dev>
References: <27215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27215#issuecomment-316427159
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it seems strange to me to merge this an hour after submitting with no explicit testing on macOS despite @Ericson2314 acknowledging that it could break macOS in the opening comment of the PR. As expected, this has now broken stdenv on master.

The darwin maintainers already have a hard time being such a minority in the community, because Linux folks inadvertently break our stuff all the time. That's frustrating but understandable because inadvertent and we don't have a good way to test Darwin from Linux; what's more frustrating is seeing an explicit understanding that this will break us and merging it anyway. I get that you requested a review from me (presumably as a Darwin representative) but I was busy and didn't get to it (nor did any other Darwin folks) and you merged it anyway, thus knowingly breaking the entire platform...
