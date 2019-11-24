From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.iso_minimal has a nondeterministic disk guid
Date: Sun, 24 Nov 2019 18:04:12 +0000
Message-ID: <74047.c557912576@nixpkgs.nixlore.dev>
In-Reply-To: <74047@nixpkgs.nixlore.dev>
References: <74047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74047#issuecomment-557912576
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah it's somehow the `isohybrid --uefi` post-processing... indeed that seems to generate a new random UUID with `uuid_generate`. Without `--uefi` it keeps it intact. I wonder if we need the `--uefi`, given `xorriso` already seems to do quite a bit of the work.
