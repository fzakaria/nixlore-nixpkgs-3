From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: move systemd-provided NSS modules to systemd module
Date: Sun, 26 Jun 2022 22:38:49 +0000
Message-ID: <86940.c1166666193@nixpkgs.nixlore.dev>
In-Reply-To: <86940@nixpkgs.nixlore.dev>
References: <86940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86940#issuecomment-1166666193
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally, here comes the truth regarding `optional config.services.nscd.enable systemd.out;`: :bangbang:
In 2017, disabling nscd did not break your system that much, the systemd nss modules were not that crucial as they are today - my motivation behind the additional check was indeed to make `nscd.enable = false;` not result in the assertion error, not knowing whether I can dare to make users who want to disable nscd jump through this additional hoop.
Historical context PR: https://github.com/NixOS/nixpkgs/pull/26967

From today's perspective, this is indeed another silent source of errors, which I was actually trying to prevent with the assertion. Thank you @flokli for not waiting two years until I shed light on the reasons, and continuing in #87016 :sweat_smile:
