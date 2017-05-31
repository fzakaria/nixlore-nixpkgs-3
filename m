From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Wed, 31 May 2017 15:38:34 +0000
Message-ID: <8247.c305227130@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-305227130
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus Hm, I don’t know. `dirmngr` of gnupg invokes `gnutls_certificate_set_x509_system_trust` and it returns an error saying “An unimplemented or disabled feature has been requested.”
Might be that our expression somehow blocks OS detection in gnutls. Will investigate.
