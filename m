From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL_CERT_FILE should be in systemd.globalEnvironment (See #8247 instead)
Date: Fri, 29 Jan 2016 00:03:00 +0000
Message-ID: <8486.c176488787@nixpkgs.nixlore.dev>
In-Reply-To: <8486@nixpkgs.nixlore.dev>
References: <8486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8486#issuecomment-176488787
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS, `security.pki.certificateFiles` is available to configure `/etc/ssl/certs/ca-bundle.crt` so we should probably re-use that instead of propagating SSL_CERT_FILE everywhere. On other platforms we should re-use the host's CA store whenever possible because not using the same set means that nix-installed programs will fail differently and it causes confusion to the users.

~~One issue right now is that `security.pki.certificateFiles` is blank by default and should probably be pre-polutated with a sensible default instead.~~ (actually it already does the right thing). Then patch openssl and friend and remove all the SSL_CERT_FILE hacks.
