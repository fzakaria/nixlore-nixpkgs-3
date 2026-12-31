From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Thu, 31 Dec 2026 01:28:48 +0000
Message-ID: <609195.c8240607541@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8240607541
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, cachix and devenv were excluded because they don't represent core components of NixOS/Nixpkgs, and I believe they should remain excluded.

Moreover, the list of channel blockers should be restricted to jobs whose failure threatens the basic functionality and usability of the channel. Popularity or importance to a particular subset of users is not enough to justify blocking channel advancement for everyone.

Furthermore, Hydra's tested set should not be abused as a notification mechanism. Its purpose is to gate channel advancement based on the health of critical components, not to ensure that every package maintainer gets notified whenever their package breaks. That responsibility belongs to dedicated monitoring and notification mechanisms.
