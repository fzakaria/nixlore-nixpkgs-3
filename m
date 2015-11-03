From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] burp: new package (backup program)
Date: Tue, 03 Nov 2015 22:51:26 +0000
Message-ID: <10812.c153514175@nixpkgs.nixlore.dev>
In-Reply-To: <10812@nixpkgs.nixlore.dev>
References: <10812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10812#issuecomment-153514175
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

burp has actually three main version:
oldstable, stable and latest
latest is sort of an in progress work and not completely suited for production yet, due to a major rewrite and new protocol and is not feature-complete yet.
stable (1.4.40) is what is currently suggested for new installations, hence it's in default.nix
oldstable is mainly useful if the burp server cannot be upgraded yet, as burp generally supports "new server, older client", but not "newer client, older server". so if the server is still 1.3.48 (e.g. debian jessie), then it's generally considered better to use the matching client (1.3.x) by the author.
