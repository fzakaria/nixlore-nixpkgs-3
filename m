From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add playonlinux derivation.
Date: Wed, 09 Sep 2015 03:40:04 +0000
Message-ID: <9708.c138770620@nixpkgs.nixlore.dev>
In-Reply-To: <9708@nixpkgs.nixlore.dev>
References: <9708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9708#issuecomment-138770620
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I just figured it out. The two files in question are $out/share/playonlinux/bin/check_dd_amd64.bz2 and $out/share/playonlinux/bin/check_dd_x86.bz2. Bunzipped, these are ELF files. The nix builder fixupPhase runs a command called `patchelf` on any ELF file it detects; however, since these two files are bzipped, `patchelf` was not detecting them. I shall bunzip them before fixupPhase and bzip them back afterwards.
