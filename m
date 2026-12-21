From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: don't propagate breeze-icons dev output
Date: Mon, 21 Dec 2026 13:49:07 +0000
Message-ID: <605144.c7914160279@nixpkgs.nixlore.dev>
In-Reply-To: <605144@nixpkgs.nixlore.dev>
References: <605144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605144#issuecomment-7914160279
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221134907.N5Om9n0XUWA6UDHklMw97TEJ9xvBtjDpd9x5eDLXRTY@z>

Thanks, the closure reduction is welcome.

Could `kdePackages.breeze-icons.out` and `hicolor-icon-theme` stay in `propagatedBuildInputs`?

The manual asks for parent themes to be propagated, and selecting `.out` should already avoid the dev output. If `buildInputs` is preferred, could you confirm that the parent theme symlinks in `$out/share/icons` are unchanged?
