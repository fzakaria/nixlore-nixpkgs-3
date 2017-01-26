From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generalize EC2 metadata gathering in NixOS
Date: Thu, 26 Jan 2017 17:23:31 +0000
Message-ID: <22105.c275451332@nixpkgs.nixlore.dev>
In-Reply-To: <22105@nixpkgs.nixlore.dev>
References: <22105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22105#issuecomment-275451332
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking that it might make sense for us to allow individual providers to inject an arbitrary script that is expected to produce a valid NixOS configuration that would then get dropped into /etc/nixos/configuration.nix at startup. EC2 could hit 169.254.169.254, packet.net could hit its thing, etc.
