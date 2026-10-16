From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Fri, 16 Oct 2026 14:43:44 +0000
Message-ID: <566470.c6217979803@nixpkgs.nixlore.dev>
In-Reply-To: <566470@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#issuecomment-6217979803
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016144344.OBVLBcIuds3EEXEoxcusqWqXzpUIP4NXi5Y4dQg26OA@z>


Reviewed head `d92a933838c432280e45bf3a3435b6c7bb08d95a` and the existing review threads. The previously reported CLI package naming issue has been addressed, so I am not repeating it.

### P2 — Escape the systemd ExecStart host argument

**File:** `nixos/modules/services/web-apps/t3code.nix:64`

`ExecStart` interpolates `cfg.host` directly into a systemd command line.

systemd interprets `%` sequences as unit specifiers. A valid scoped IPv6 address such as `fe80::1%eth0` therefore produces an invalid unit.

Independently reproduced with systemd 257 using `systemd-analyze verify`, which reports:

`Failed to resolve unit specifiers in fe80::1%eth0: Invalid slot`

**Suggested fix:** Add `utils` to the NixOS module arguments and replace `${cfg.host}` with `${utils.escapeSystemdExecArg cfg.host}`. This properly quotes the argument and escapes systemd specifiers.

### Non-blocking — Track dependency on #555814

The module now correctly defaults to `pkgs.t3code-cli`, addressing the previous review.

However, that package is introduced by #555814, which is still open. The module cannot currently evaluate against standalone nixpkgs master.

Please add `Depends on #555814` to the PR description and rebase after the package split merges.

During rebasing, also ensure `passthru.tests.nixos = nixosTests.t3code` moves to `pkgs/by-name/t3/t3code-cli/package.nix`, so the test is attached to the CLI package rather than the old package.

### Non-blocking — Document non-loopback exposure

**File:** `nixos/modules/services/web-apps/t3code.nix`, `host` and `openFirewall` options.

Consider documenting that non-loopback access should be restricted to trusted networks or protected by appropriate access controls.

T3 Code launches coding agents with the configured user permissions, including access to repositories and provider credentials.

### CI — Commit message

`Lint / commits` is still failing at the current head.

The latest commit subject is:

`Update nixos/modules/services/web-apps/t3code.nix`

The CI log reports that it lacks the required colon followed by whitespace.

Suggested replacement:

`nixos/t3code: default to CLI package`
