From: "martintrojer" <martintrojer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayward: init at 26.12.2
Date: Tue, 29 Dec 2026 19:04:26 +0000
Message-ID: <608924.c8196624065@nixpkgs.nixlore.dev>
In-Reply-To: <608924@nixpkgs.nixlore.dev>
References: <608924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608924#issuecomment-8196624065
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229190426.f-ik9lOVkEd-sZwAXCBZ8vQI4oYWaimxDMn7eeWF3lI@z>

Updated to stable 26.12.0 and addressed review comments:
- Enabled `doCheck` with `mesa.llvmpipeHook`, skipping only tests that require network oracle fixtures or `/var/tmp` (1611 passed).
- Set `meta.changelog` using `${finalAttrs.src.tag}` (without duplicating the `swayward-` prefix since `src.tag` already includes it).
- Grouped function inputs by role.
- Kept `passthru.providedSessions = [ "swayward" ]` (used by `services.displayManager.sessionPackages`) and `install -Dm644` in `postInstall` (Cargo crate, not CMake).
