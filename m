From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_netsurf:_3.5_=E2=86=92_3.9?=
Date: Sat, 27 Jul 2019 21:29:08 +0000
Message-ID: <65360.c515714787@nixpkgs.nixlore.dev>
In-Reply-To: <65360@nixpkgs.nixlore.dev>
References: <65360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65360#issuecomment-515714787
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one thing though I'm not sure about the ca-bundle patch; it assumes one wants the global `/etc/ssl/certs/ca-bundle.crt` path. It is likely to be present on non-NixOS distros, but I'm not sure it's ideal to rely on that existing.

I see some other derivations are built to embed the path of the `ca-bundle` for the current nixpgkgs release, which *I* think is likely better, at least better self-contained within nixpkgs. Will search a bit to see if there's a preferred stance for nixpkgs.
