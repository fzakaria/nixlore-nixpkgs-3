From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsb_release useless on NixOS
Date: Mon, 13 Feb 2017 14:59:41 +0000
Message-ID: <22729.c279415374@nixpkgs.nixlore.dev>
In-Reply-To: <22729@nixpkgs.nixlore.dev>
References: <22729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22729#issuecomment-279415374
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth noting that having (maybe it needs to be a non-symlink though?) `/etc/lsb_release` makes `grub-mkconfig` of other distros try to add NixOS configurations to their grub configurations, which is probably not desirable: https://github.com/NixOS/nixpkgs/issues/7406#issuecomment-94392628
