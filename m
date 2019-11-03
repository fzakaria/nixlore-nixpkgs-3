From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Sun, 03 Nov 2019 09:46:58 +0000
Message-ID: <72401.c549120393@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-549120393
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault The short answer is, basically, “for the same reasons why we do not just use Portage”.

Dracut is essentially a “build system” written in Shell that takes a bunch of modules and combines them. Nix does the same and does it better.
I considered wrapping a NixOS-like module system around Dracut, but that just felt weird in the end. I also want it to be very flexible, build packages differently depending on settings (to minimise the closure size), and also, as I mentioned in the first message, have it working on my phone – I am not very closely familiar with Dracut, but I imagine that could be tricky.
