From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: login manager (slim, lightdm) does not start the window manager
Date: Sat, 22 Apr 2017 12:41:41 +0000
Message-ID: <25068.c296370665@nixpkgs.nixlore.dev>
In-Reply-To: <25068@nixpkgs.nixlore.dev>
References: <25068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25068#issuecomment-296370665
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, a git bisect says its 6b7c5ba5353e2a81255879173de758fc5f08be62

i also discovered, that the lightdm, slim, and gdm testcases are not channel-critical, and the gdm test has never passed on the 17.03 channel

http://hydra.nixos.org/job/nixos/release-17.03/nixos.tests.gnome3-gdm.x86_64-linux
