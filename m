From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnfc on macOS
Date: Sun, 05 Feb 2017 01:07:25 +0000
Message-ID: <22450.c277489856@nixpkgs.nixlore.dev>
In-Reply-To: <22450@nixpkgs.nixlore.dev>
References: <22450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22450#issuecomment-277489856
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, now I see. Without `--pure` it found Homebrew `pkg-config` (as the expression does not depend on `pkgconfig` and therefore the system `pkg-config` is not shadowed) and it told it about libusb installed from Homebrew. So, apparently libusb is the culprit.
