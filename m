From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Wed, 31 May 2017 15:22:13 +0000
Message-ID: <8247.c305221720@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-305221720
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am only asking because fetching gpg keys currently fails on darwin exactly because gnutls does not seem to be capable of locating any certificates.

@kirelagin It seems to me that gnutls on darwin reads the real MacOS certificates. I see no reason to force it to use nix ca-cartificates.crt in place of the global system store. The code fetches them using SecTrustSettingsCopyCertificates. That should do it. Could you investigate more your particular issue ?
