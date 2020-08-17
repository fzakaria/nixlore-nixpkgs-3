From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: add SRI hash support
Date: Mon, 17 Aug 2020 13:31:38 +0000
Message-ID: <79987.c674883355@nixpkgs.nixlore.dev>
In-Reply-To: <79987@nixpkgs.nixlore.dev>
References: <79987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79987#issuecomment-674883355
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I meant what attribute would we use for flat file hashes if we want to distinguish them from NAR hashes. `fechurl` currently uses `sha256` for both and used a separate `recursiveHash` attribute as a switch between the two `outputHashMode`s. So it does not say whether it's a NAR hash or a flat file hash any more that `integrity` would.
