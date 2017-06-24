From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub installer: remove old kernels before copying new ones.
Date: Sat, 24 Jun 2017 15:06:37 +0000
Message-ID: <26165.c310843870@nixpkgs.nixlore.dev>
In-Reply-To: <26165@nixpkgs.nixlore.dev>
References: <26165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26165#issuecomment-310843870
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I've confirmed this problem in a VM. It currently exists in our systemd-boot installer. One solution would be to postpone removal of files from `/run/booted-system` until after you have swapped the configuration. I'll try to implement this for GRUB and systemd-boot later.
