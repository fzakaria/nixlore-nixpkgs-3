From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-locales fails to compile and install on a prefixed nix installation.
Date: Tue, 23 Jun 2026 17:42:51 +0000
Message-ID: <15910.c4781903566@nixpkgs.nixlore.dev>
In-Reply-To: <15910@nixpkgs.nixlore.dev>
References: <15910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15910#issuecomment-4781903566
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibc-locales/locales.nix has since been rewritten to derive the locale-archive path dynamically from `$NIX_STORE` and ${buildPackages.glibc.out} rather than assuming a /nix/store layout, so the original failure no longer applies. The repro is also obsolete (it overrides the long-removed nixUnstable on Nix 1.12pre).

Custom storeDir installs remain an unsupported niche — the recommended approach is keeping the store at /nix/store via nix-user-chroot/rootless Nix (as suggested above). Closing as obsolete and stale; please open a fresh issue if a current prefixed install still hits this.
