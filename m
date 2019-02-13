From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium: Custom certificates
Date: Wed, 13 Feb 2019 13:24:20 +0000
Message-ID: <27800.c463197749@nixpkgs.nixlore.dev>
In-Reply-To: <27800@nixpkgs.nixlore.dev>
References: <27800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27800#issuecomment-463197749
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ancient but I may want to revisit this.
In Chromium, one could change this code to be able to provide a custom NSS DB (it seems they load `${HOME}/.pki/nssdb` by default): https://cs.chromium.org/chromium/src/crypto/nss_util.cc?q=NSS_InitReadWrite&sq=package:chromium&g=0&l=662
