From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bash: disable CoreFoundation in bundled gettext on darwin
Date: Tue, 03 Nov 2026 17:54:35 +0000
Message-ID: <565511.r5757036353@nixpkgs.nixlore.dev>
In-Reply-To: <565511@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#pullrequestreview-5757036353
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103175435.O1CLRaiBjO-24iXUP62kz22en0-hw9W1Opn3Gk-tEVg@z>

Changes requested.

Nice finding! I'm hitting this as well.

Could we leave gettext on but just disable the usage of CoreFoundation, please? Otherwise bash loses the internationalization capabilities completely.

With disabling CF we only lose the ability for bash to query from the macOS what one had set as their language settings in the macOS settings etc, as a default in those cases where nothing is set
