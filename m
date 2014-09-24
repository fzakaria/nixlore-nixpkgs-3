From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3.14 requires new fontconfig
Date: Wed, 24 Sep 2014 05:58:10 +0000
Message-ID: <4232.c56628088@nixpkgs.nixlore.dev>
In-Reply-To: <4232@nixpkgs.nixlore.dev>
References: <4232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4232#issuecomment-56628088
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's about config location. It should put the default config into `${fontconfig}/etc` (each fontconfig its own version of default), and only read overrides from `/etc/fonts-nix` where the user is responsible to put stuff compatible with all versions (s)he uses.
