From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitfocus-companion: more customisation over LD_LIBRARY_PATH
Date: Fri, 18 Dec 2026 07:38:12 +0000
Message-ID: <601630.c7833729397@nixpkgs.nixlore.dev>
In-Reply-To: <601630@nixpkgs.nixlore.dev>
References: <601630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601630#issuecomment-7833729397
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied review and tested with `nix-build -E 'let pkgs=import <nixpkgs> {}; in pkgs.callPackage (import ./package.nix) { moduleLibraries = [ pkgs.pipewire pkgs.pulseaudio pkgs.alsa-lib ]; }' --keep-failed` plus with my current setup.

Everything works as expected.
