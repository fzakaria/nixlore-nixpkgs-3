From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace `command-not-found' with nix-index
Date: Sun, 16 Jan 2022 06:23:32 +0000
Message-ID: <39789.c1013819172@nixpkgs.nixlore.dev>
In-Reply-To: <39789@nixpkgs.nixlore.dev>
References: <39789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39789#issuecomment-1013819172
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this not just because the current index is bigger?

Hmm... that appears to be true. `nix-locate -r '.*' | wc -l` outputs `15748730` ≈ 1.6 x 10^7 entries, whereas `nix-locate -w -r '^/bin/.*$' | wc -l` outputs `131175` ≈ 1.3 x 10^5 entries, which indicates a roughly 120x speedup.

This change makes sense, then, especially if the `/bin` database is only 270K.
