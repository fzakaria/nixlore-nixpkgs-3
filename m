From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging x-updates
Date: Wed, 08 May 2013 13:05:52 +0000
Message-ID: <490.c17604116@nixpkgs.nixlore.dev>
In-Reply-To: <490@nixpkgs.nixlore.dev>
References: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490#issuecomment-17604116
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also wondering how Mesa managed to go from 50 to 261 MiB. Apparently every driver has grown by 16 MiB or so:

```
$ l /nix/store/82yrdifgdbq10lmc6z6l9w92ivq0hr6p-mesa-8.0.4/lib/dri/i915_dri.so 
-r-xr-xr-x 1 root root 4.7M Jan  1  1970 /nix/store/82yrdifgdbq10lmc6z6l9w92ivq0hr6p-mesa-8.0.4/lib/dri/i915_dri.so
$ l /nix/store/gk60dl9bd6gcdrm0rmyljl03r5pw4n42-mesa-noglu-9.1.2/lib/dri/i915_dri.so
-r-xr-xr-x 1 root root 20M Jan  1  1970 /nix/store/gk60dl9bd6gcdrm0rmyljl03r5pw4n42-mesa-noglu-9.1.2/lib/dri/i915_dri.so
```
