From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouth not useable as a systempkg
Date: Thu, 16 Apr 2015 14:49:28 +0000
Message-ID: <7400.c93753510@nixpkgs.nixlore.dev>
In-Reply-To: <7400@nixpkgs.nixlore.dev>
References: <7400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7400#issuecomment-93753510
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS philosophy: installing stuff (e.g. putting into `systemPackages`) doesn't by itself activate any services and such.

Adding it into `systemd.packages` should make systemd consider the units defined in the package, although I'm unsure that's enough in this particular case. Ideally, in future we might have `services.plymouth.enable = true;`.
