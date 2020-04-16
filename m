From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Build with VA-API but disable it by default
Date: Thu, 16 Apr 2020 10:35:54 +0000
Message-ID: <85253.c614566177@nixpkgs.nixlore.dev>
In-Reply-To: <85253@nixpkgs.nixlore.dev>
References: <85253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85253#issuecomment-614566177
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash huge thanks for your testing, that's very helpful! As for AArch64 I decided to disable VA-API for now as I'm not sure if we could get this to work properly across all platforms or if we even package VA-API drivers for GPUs on ARM systems.

If you have time for it: Could you test the new version of this PR again (which would also cover #85360) to verify that the regressions are gone. The only difference for AArch64 should now be the additional `--disable-accelerated-video-decode --disable-accelerated-video-encode` flags (could be avoided as well but then we might risk enabling VA-API at runtime if we should build it for AArch64 in the future).
