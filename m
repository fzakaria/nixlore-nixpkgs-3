From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: renew after rebuild and on boot
Date: Sat, 29 Feb 2020 14:32:00 +0000
Message-ID: <81371.c592951265@nixpkgs.nixlore.dev>
In-Reply-To: <81371@nixpkgs.nixlore.dev>
References: <81371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81371#issuecomment-592951265
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been running `systemctl start acme-example.com` manually, which is somewhat of a workaround :/

Is this intended for the PR issue or the one I pointed out? If the latter, then I'm not sure this works, since it'll just see that the cert is new enough and doesn't need renewing. I had to manually set `validMinDays` high to get it to renew.
