From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa Darwin support
Date: Tue, 09 Jul 2019 13:00:07 +0000
Message-ID: <63912.c509632083@nixpkgs.nixlore.dev>
In-Reply-To: <63912@nixpkgs.nixlore.dev>
References: <63912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63912#issuecomment-509632083
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 changes are larger ATM:
```diff
-       DRI drivers:     nouveau
+       DRI drivers:     no

-       Vulkan drivers:  amd
-       Vulkan ICD dir:  share/vulkan/icd.d
+       Vulkan drivers:  no

-       Gallium drivers: virgl nouveau vc4 freedreno etnaviv swrast
-       Gallium st:      mesa xa xvmc xvmc vdpau omxbellagio va nine
+       Gallium drivers: kmsro v3d vc4 freedreno etnaviv nouveau tegra virgl lima swrast
+       Gallium st:      mesa xa xvmc xvmc vdpau va nine
```

I shall hope that their defaults are generally better than what we had :woman_shrugging:  No critical problem seems likely.  I pushed the rebase to staging-next as 5c8472a2a17.
