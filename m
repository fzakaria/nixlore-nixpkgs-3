From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EC2 EBS instances use ephemeral disks for /nix unionfs
Date: Tue, 26 Jan 2016 18:43:10 +0000
Message-ID: <12613.c175168662@nixpkgs.nixlore.dev>
In-Reply-To: <12613@nixpkgs.nixlore.dev>
References: <12613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12613#issuecomment-175168662
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root store size isn't taken into account at all on these instances. I
upped the root store to 100g and the size increases, but /nix is still
placed on xvdb, a 4g volume.
