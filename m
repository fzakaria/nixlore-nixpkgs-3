From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: wait between restarts
Date: Sat, 19 Dec 2026 03:39:21 +0000
Message-ID: <602259.rc4985988020@nixpkgs.nixlore.dev>
In-Reply-To: <602259.patch.7095fda04162@nixpkgs.nixlore.dev>
References: <602259@nixpkgs.nixlore.dev> <602259.patch.7095fda04162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602259#discussion_r4985988020
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -172,6 +172,9 @@ in
>              "CAP_SETUID"
>            ];
>            Restart = "on-abnormal";
> +          # The default of 100ms uses up the start limit below within a second
> +          # when a file sssd needs, such as environmentFile, is not there yet.
> +          RestartSec = "10s";

This ends up working around StartLimitBurst=5 / StartLimitIntervalSec=50s just below it (5 × 10s = 50s).

If infinite retries are really what we want here, setting StartLimitIntervalSec=0 explicitly (along with RestartSteps=/RestartMaxDelaySec= for backoff) would be clearer.

Note though that turning off the start limit for everyone also means a misconfigured setup will keep retrying instead of entering failed.
