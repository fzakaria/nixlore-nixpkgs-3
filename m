From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Tue, 21 Sep 2021 06:32:06 +0000
Message-ID: <59999.c923681440@nixpkgs.nixlore.dev>
In-Reply-To: <59999@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#issuecomment-923681440
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, and @pSub removed as maintainer due to a lack of activity with this PR over the last 2 years.

@fzakaria It looks like `META-INF/MANIFEST.MF` is sorted & empty lines removed? It's been a while since I submitted this patch; that behavior was carried over from the original `canonicalizeJarManifest` function. Further documentation or fixes are welcome; I know that this PR works and just want it to finally get merged so I can use `ipscan` from upstream Nixpkgs.

> Doing it in a hook vs the fixupPhase is also of interest

`canonicalizeJarsIn` is called in `fixupOutputHooks`, which are ran directly after `runHook preFixup` in the default `fixupPhase`.
