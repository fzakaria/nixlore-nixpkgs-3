From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on BananaPi M1: Failing to build packages
Date: Wed, 19 Jul 2017 22:30:34 +0000
Message-ID: <27052.c316537962@nixpkgs.nixlore.dev>
In-Reply-To: <27052@nixpkgs.nixlore.dev>
References: <27052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27052#issuecomment-316537962
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turned out, that `/tmp` is mounted in RAM on my distro... Thanks for the help.

Fixed that with disabling the mounting of `tmp` as `tmpfs`.

`systemctl mask tmp.mount`.
