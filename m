From: "telans" <telans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 5.0.0.2997 -> 5.0.0.3190
Date: Tue, 29 Dec 2026 14:33:36 +0000
Message-ID: <602958.c8188906780@nixpkgs.nixlore.dev>
In-Reply-To: <602958@nixpkgs.nixlore.dev>
References: <602958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602958#issuecomment-8188906780
X-GitHub-Login: telans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ❌ 1 package failed to build:
> [...]
> Failed: 1
> ```

Not sure if the same, but the `DatabaseTargetFixture.write_long_log` test is just flaky and was previously reported to Sonarr with a slightly different test: https://github.com/Sonarr/Sonarr/issues/7811. It doesn't complete within the timer under heavy load. I managed to replicate it (1 in 24 times) and I assume it's always been present but just not hit. Probably worth ignoring the test since it was closed as not planned upstream.

> Huh, weird. My first build worked, but when I run with --check:
> 
> ```
> error: derivation '6qg3wrg03iwfigr5kr2zhb9q888qnh1k-sonarr-5.0.0.3190.drv' may not be deterministic: outputs differ
>          output '/nix/store/4xxk87dc7wq3xl90sddiwz34bnfwkpjp-sonarr-5.0.0.3190' differs
> ```

The output file order of `vite-css-modules` used by Sonarr isn't reproducible. Upstream report (and PR) here: https://github.com/privatenumber/vite-css-modules/issues/122. Might be a while before that gets pulled into Sonarr though. Attached is a patch (AI-assisted) that applies here and fixes reproducibility for me.

[review-602958.patch](https://github.com/user-attachments/files/36970929/review-602958.patch)
