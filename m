From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss lookups on many non-NixOS distros broken after glibc upgrade (whoami: "cannot find name for user ID", openssh (ssh): "no user exists for uid", emacs: "user has no home directory")
Date: Thu, 16 Nov 2017 20:25:24 +0000
Message-ID: <31700.c345051762@nixpkgs.nixlore.dev>
In-Reply-To: <31700@nixpkgs.nixlore.dev>
References: <31700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31700#issuecomment-345051762
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are not using the compatibility mode offered by `nsswitch.conf(5)`, you can edit `/etc/nsswitch.conf` and replace `compat` by `files`.
