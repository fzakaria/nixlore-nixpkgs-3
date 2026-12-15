From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {make-tarball.nix,nixos/channel}: group similar files in the tarballs
Date: Tue, 15 Dec 2026 00:02:45 +0000
Message-ID: <599530.c7718170907@nixpkgs.nixlore.dev>
In-Reply-To: <599530@nixpkgs.nixlore.dev>
References: <599530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599530#issuecomment-7718170907
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also give zstd a 128 MiB window (--long=27), up from 8 MiB. That is the largest window decoders accept without extra options, so plain zstd -d, tar --zstd and Nix itself still unpack the tarballs.

Making it require 16x more RAM, including while decompressing (I think?), doesn't seem like the best, but the others sound good.
