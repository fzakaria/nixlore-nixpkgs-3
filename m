From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub installer: remove old kernels before copying new ones.
Date: Sun, 28 May 2017 11:17:19 +0000
Message-ID: <26165.c304507535@nixpkgs.nixlore.dev>
In-Reply-To: <26165@nixpkgs.nixlore.dev>
References: <26165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26165#issuecomment-304507535
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more thought this was a false alarm: after `nix-collect-garbage -d` the user would still have current system kernel in their `/boot` after the first switch. It won't be touched on (3) so everything seems to be okay but I need someone to confirm my judgement.
