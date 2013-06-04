From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add "/run/current-system/sw/bin" to the default search path returned by "getconf CS_PATH"
Date: Tue, 04 Jun 2013 12:32:27 +0000
Message-ID: <586.c18905767@nixpkgs.nixlore.dev>
In-Reply-To: <586@nixpkgs.nixlore.dev>
References: <586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586#issuecomment-18905767
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use Nix to manage software that's installed on a Linux box on which I don't have super user privileges. On that machine, I cannot create anything in `/run` -- my store lives in `/home/simons/.nix` --, so I clearly don't want Nixpkgs software to depend on a `/run` path in any way, because I cannot control it.

IMHO, it's okay to hack glibc to find executables in `/run/current-system/sw/bin` for the benefit of NixOS users, but I would not recommend extending this "feature" in any way, i.e. Nix packages should work just fine without that directory.
