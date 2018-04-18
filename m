From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: fails non-deterministically with predictable interface names
Date: Wed, 18 Apr 2018 08:17:24 +0000
Message-ID: <39069.c382304363@nixpkgs.nixlore.dev>
In-Reply-To: <39069@nixpkgs.nixlore.dev>
References: <39069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39069#issuecomment-382304363
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only relevant change to `udev` rules that I found so far is that we use a custom version of  `80-net-setup-link.rules` when predictable interface names are enabled. Not sure why the built-in upstream solution doesn't work for us.
