From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashtop: init at 0.8.23
Date: Mon, 04 May 2020 20:51:55 +0000
Message-ID: <86673.r405337677@nixpkgs.nixlore.dev>
In-Reply-To: <86673@nixpkgs.nixlore.dev>
References: <86673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86673#pullrequestreview-405337677
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `buildInputs` are not being carried over as runtime deps, which is the cause of the failure under a pure nix shell -- they're simply expected to (impurely) be present.

You can easily reproduce this from a nixpkgs-review shell by running `nix-shell --pure`. Then, try editing the nixpkgs-review shell.nix, manually adding the dependencies. Rerun the pure shell, and now it's working.

The paths to sed, ps, ... should either be patched in or the entire tool should be wrapped with a `PATH` that pulls in the deps.
