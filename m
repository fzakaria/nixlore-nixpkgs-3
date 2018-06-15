From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] multiple-outputs: always build static libraries
Date: Fri, 15 Jun 2018 06:58:45 +0000
Message-ID: <41935.c397531684@nixpkgs.nixlore.dev>
In-Reply-To: <41935@nixpkgs.nixlore.dev>
References: <41935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935#issuecomment-397531684
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--enable-static` will also undermine the effect of #41819 (once enabled for all Nixpkgs) because it adds e.g. `old_library='libxml2.a'` to `libxml2.la`. This can be mitigated by clearing `old_library` in the original libtool file before `moveToOutput static`, or by teaching `pruneLibtoolFiles` to clear it when the static library is not present near the libtool file.
