From: "lukasgierth" <lukasgierth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] purple-ssh: init at 3.35.0
Date: Sat, 14 Nov 2026 00:32:36 +0000
Message-ID: <587566.c6868545648@nixpkgs.nixlore.dev>
In-Reply-To: <587566@nixpkgs.nixlore.dev>
References: <587566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587566#issuecomment-6868545648
X-GitHub-Login: lukasgierth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114003236.c1GWgnhDu4_Q2qaGiIb98yEOYemMWAJ0NhM_jXFLDLg@z>

Pushed `7e108392165c`.

1. **Tests enabled.** Removed `doCheck = false`, added `nativeCheckInputs = [ openssh writableTmpDirAsHomeHook ]` and both skips. Also `__darwinAllowLocalNetworking = true;` — the mockito tests bind a local socket, which the darwin sandbox blocks. x86_64-linux: 7366 passed, 0 failed, 2 filtered. Note: `--skip` matches the bare test name, so the integration test has no `oneshot_askpass_e2e::` prefix.
2. Cross-build guard via `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)`; completions unchanged.
3. `tag` instead of `rev`; same hash and same output path.
4. `doInstallCheck = true` + `versionCheckHook`; log: `Successfully managed to find version 3.34.2 ... bin/purple --version`.

`nixfmt-rfc-style` and `nixpkgs-vet` clean. All nixpkgs-review builds are passing.

The `loginline-ops` review is the same change request, posted from the wrong account by mistake. Please dismiss it so it does not block the merge.
