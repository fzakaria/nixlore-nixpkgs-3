From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Wed, 17 Mar 2021 05:55:06 +0000
Message-ID: <88767.c800816848@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#issuecomment-800816848
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rebased [my branch](https://github.com/zhaofengli/nixpkgs/commits/librem) against master, now that squeekboard is added into Nixpkgs in #116253. It seems to work fine on my PinePhone.

In case you are interested in trying out [Purism's patches](https://source.puri.sm/Librem5/debs/gtk/-/tree/pureos/byzantium/debian/patches) against GTK which implement mobile-friendly versions of some GTK components/dialogs, you can cherry-pick [this commit](https://github.com/zhaofengli/nixpkgs/commit/e7e7d76713f29d61dd1247b47f059b08f8a77b11) and replace the system GTK with one that have `withPurismPatches = true` in `system.replaceRuntimeDependencies`.
