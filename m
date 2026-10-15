From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Thu, 15 Oct 2026 00:17:49 +0000
Message-ID: <573087.c6181397275@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#issuecomment-6181397275
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261015001749.w4FoAbqvWs3V6ivNYNQFFoMGs_PgxoWIZm7cFQvLdpM@z>

> @nyabinary Switched to sable-next 2.0.2 and tested it (login, encrypted messages, voice messages, calls). Ready for review again.

A few things: you should move the actual executable and CEF libraries/resources into `$out/libexec/sable`, leaving only the sable launcher in `$out/bin`, using makeBinaryWrapper (not `makeWrapper`) with the existing GApps wrapper arguments with the rationale that would keep CEF’s resources beside the executable without exposing its helper binaries on `PATH`. Also I'm pretty sure (correct me if I'm wrong) that ``nix-update-script`` won't update the pinned CEF version or its hashes, so updates that change the required CEF version are going to fail to build.
