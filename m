From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Support mopidy on Darwin
Date: Tue, 27 Feb 2018 07:30:46 +0000
Message-ID: <35419.c368773014@nixpkgs.nixlore.dev>
In-Reply-To: <35419@nixpkgs.nixlore.dev>
References: <35419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35419#issuecomment-368773014
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, with openssl NIX_SSL_CERT_FILE and SSL_CERT_FILE are use to override this at runtime making the default less important. The installer will point this to the default profile which should always contain cacert.

On darwin there's also `/etc/ssh/cert.pem` but I'm not sure how reliable that is, I've seen people running into issues with that. Alternatively any system installed with the nix installer will have a default profile, using `/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt` will be equivalent to the default NIX_SSL_CERT_FILE. Perhaps that's the most reasonable default since it's still possible to override that by installing a custom cacert package.
