From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: renew after rebuild and on boot
Date: Sat, 29 Feb 2020 14:28:20 +0000
Message-ID: <81371.c592950931@nixpkgs.nixlore.dev>
In-Reply-To: <81371@nixpkgs.nixlore.dev>
References: <81371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81371#issuecomment-592950931
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running `systemctl start acme-example.com` manually, which is somewhat of a workaround :/

> Doesn't need to be addressed in this PR, but a related issue is that the certificates aren't force-renewed after relevant certificate settings (like the ocspMustStaple I add in #80900) are changed.

On our side, I guess one thing that comes to mind is to hash all flags together and concoct some shell script that will force renewal when hash changes. `lego` upstream might be better placed to deal with this, however, and handling it there would benefit users of other distributions as well.
