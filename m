From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Fri, 11 Jun 2021 18:56:58 +0000
Message-ID: <8247.c859778410@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-859778410
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Finally #96763 made it into unstable. We now have all nss-based application using p11-kit and reading certificates from the system-wide trust store!

…and this change needed to be turned off specifically for Firefox due to #126065 — the current form of p11-kit integration is not enough for Firefox, because the Mozilla code relies on the `CKA_NSS_MOZILLA_CA_POLICY` attribute, therefore the conversion of the builtin NSS certificate store to a format supported by p11-kit must be performed in a way that preserves that attribute (and some others too). If this is not fixed, at some future time (when the ESR branch will switch to 91) the `firefox-esr` and `thunderbird` packages would need the same treatment .
