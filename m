From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Abort Qt builds that do not use a supported deriver
Date: Tue, 08 Oct 2019 15:04:46 +0000
Message-ID: <70691.c539557428@nixpkgs.nixlore.dev>
In-Reply-To: <70691@nixpkgs.nixlore.dev>
References: <70691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70691#issuecomment-539557428
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Things that use `mkDerivationWith` fail to build like `kcc`. How about a check in the qtbase setup hook that wrapQtAppsHook is present?

This satisfies things that use `mkDerivationWith`, but it will break things that don't use any Qt deriver. It is not sufficient to only use `wrapQtAppsHook`.
