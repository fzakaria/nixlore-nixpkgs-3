From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_11: 11.27.0 -> 11.29.1
Date: Sun, 20 Dec 2026 09:10:58 +0000
Message-ID: <604673.c7883986182@nixpkgs.nixlore.dev>
In-Reply-To: <604673@nixpkgs.nixlore.dev>
References: <604673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604673#issuecomment-7883986182
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220091058.Yy6RFpG1z64bmmCRspeRjkHPV-yl34kkGys-GQkqesU@z>

- aonsoku.pnpmDeps hash mismatch on master, though it has worked before and is cached by hydra :thinking: 
- deadlock-mod-manager-cef seems to be fail due to tauri version mismatches. Works fine on master though? Weird
- clash-verge-rev seems to have been dropped just a moment ago
- element-web-unwrapped.element-call-component.matrix-js-sdk.pnpmDeps) hash mismatch on master. Same as aonsoku above. Weird
- gitify.pnpmDeps: ERR_PNPM_OUTDATED_LOCKFILE
- inngest unrelated failure
- karakeep.pnpmDeps hash mismatch only in our branch

So far only karakeep.pnpmDeps is interesting.

Also note that my nixpkgs-review included a patch to invalidate all pnpmDeps derivations. So it rebuilds ALL pnpm packages, not just pnpm 11
