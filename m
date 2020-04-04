From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 04 Apr 2020 00:40:39 +0000
Message-ID: <83618.c608913267@nixpkgs.nixlore.dev>
In-Reply-To: <83618@nixpkgs.nixlore.dev>
References: <83618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83618#issuecomment-608913267
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re `gobject-introspection`, we need to tweak the `preBuild` hook to symlink `.${stdenv.targetPlatform.extensions.sharedLibrary}`, not `.so`.

That reminds me, `libregress-1.0.so` is not actually cleaned from the `$out`. Likely because `preInstallPhases` has been already added to `phases` before any phase is run. We need to choose a different hack (possibly just move it to `postInstall`).
