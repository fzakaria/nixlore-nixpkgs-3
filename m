From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_11: 11.27.0 -> 11.29.1
Date: Sun, 20 Dec 2026 17:16:35 +0000
Message-ID: <604673.c7891040292@nixpkgs.nixlore.dev>
In-Reply-To: <604673@nixpkgs.nixlore.dev>
References: <604673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604673#issuecomment-7891040292
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220171635.sVsnr8NChnksHANwm22Xp45qumsyd35jzne3P0lwkT4@z>

>  * aonsoku.pnpmDeps hash mismatch on master, though it has worked before and is cached by hydra 🤔
>  * deadlock-mod-manager-cef seems to be fail due to tauri version mismatches. Works fine on master though? Weird
>  * clash-verge-rev seems to have been dropped just a moment ago
>  * element-web-unwrapped.element-call-component.matrix-js-sdk.pnpmDeps) hash mismatch on master. Same as aonsoku above. Weird
>  * gitify.pnpmDeps: ERR_PNPM_OUTDATED_LOCKFILE
>  * inngest unrelated failure
>  * karakeep.pnpmDeps hash mismatch only in our branch

Continuation:

- microsoft-rush.pnpmDeps ERR_PNPM_LOCKFILE_CONFIG_MISMATCH
- n8n.pnpmDeps ERR_PNPM_OUTDATED_LOCKFILE
- project-graph unrelated
- froide-govplan fails due to python3Packages.django-filingcabinet.pnpmDeps hash mismatch
- froide same
- readest tauri version mismatch
- python3Packages.django-filingcabinet.pnpmDeps hash mismatch on master
- tabularis actually builds fine, just takes a long time
- obliteratus also does
- vue-language-server.pnpmDeps ERR_PNPM_OUTDATED_LOCKFILE
- vikunja actually builds fine
- vikunja-desktop same
- rembg same!

Weird that so many builds are actually fine. I assume tabularis taking ages might have made the other builds fail or something.

Anywho, we only got one new hash mismatch and just a few builds where the lockfile needs to be updated. That seems okay to me
