From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt libraries shouldn't end up in system-path
Date: Thu, 09 Jun 2016 14:05:17 +0000
Message-ID: <15498.c224904742@nixpkgs.nixlore.dev>
In-Reply-To: <15498@nixpkgs.nixlore.dev>
References: <15498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15498#issuecomment-224904742
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, removing `/run/current-system/sw/lib/libQt*` from the system path allows me to run Krita (built atop 5.6.1) even though I have it "contaminated" with 5.5's modules. This can serve as a workaround (ugly one because you have to patch `nixos/modules/config/system-path.nix`).

EDIT: with 5.6.1 I need to remove `lib/qt5` too. So it's essentially "hack-remove Qt from system path" which would break at least input methods I think. Not recommended.
