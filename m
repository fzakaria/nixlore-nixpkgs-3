From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: don't propagate breeze-icons dev output
Date: Thu, 24 Dec 2026 15:14:52 +0000
Message-ID: <605144.c8037510483@nixpkgs.nixlore.dev>
In-Reply-To: <605144@nixpkgs.nixlore.dev>
References: <605144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605144#issuecomment-8037510483
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224151452.lFgAhmzob2abcnpSNleP2nOT5vOe8C80t-ASE7XYMzM@z>

I agree that separating the Breeze icon data from `libKF6BreezeIcons.so` would be worth investigating.

My experiments confirm that `qtbase` remains in the runtime closures of both Papirus and Papirus Maia, even after removing the propagated development dependencies.

A dedicated output containing only the Breeze icon theme files could substantially reduce the closure sizes of icon themes that inherit from Breeze.

I think this would make a worthwhile follow-up PR.
