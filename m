From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usermod does not modify ownership in /nix/var/nix/
Date: Wed, 31 Aug 2016 00:22:23 +0000
Message-ID: <18089.c243622543@nixpkgs.nixlore.dev>
In-Reply-To: <18089@nixpkgs.nixlore.dev>
References: <18089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18089#issuecomment-243622543
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `usermod` usually scan the file system to update ownership? It might make sense to adjust ownership in the nix profile init script, but I'm unsure whether it is reasonable to expect `usermod` to maintain consistent ownership in general.
