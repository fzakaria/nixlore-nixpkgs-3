From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: use wrapQtAppsHook for the client
Date: Fri, 30 Aug 2019 04:31:30 +0000
Message-ID: <66550.c526451276@nixpkgs.nixlore.dev>
In-Reply-To: <66550@nixpkgs.nixlore.dev>
References: <66550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66550#issuecomment-526451276
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, dang, I didn't think of searching before writing a fix... #67746 solves the issue by using `mkDerivation` as given by `callPackage`, and removes the dangerous `with stdenv;`. Should we prefer using the right `mkDerivation` over re-implementing the patch logic?

Though, I guess this becomes an issue with `quasselCore`. Well, it does work fine when wrapped, so maybe it's a non-issue?
