From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Tue, 04 Apr 2023 08:57:17 +0000
Message-ID: <8247.c1495599596@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-1495599596
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was there ever any documentation produced about what the right pattern is? I see a lot of uses of `${cacert}/etc/ssl/certs/ca-bundle.crt`, both within nixpkgs and other repos using nix, which if I understand correctly is not the right thing to do: https://sourcegraph.com/search?q=context%3Aglobal+%24%7Bcacert%7D%2Fetc%2Fssl%2Fcerts%2Fca-bundle.crt&patternType=standard&sm=1&groupBy=repo.

If I understand it correctly `cacert` is a package that should be used by NixOS, but not by packages themselves, packages should assume there is a ca store either defined in the `NIX_SSL_CERT_FILE` environment variable or in `/etc/ssl/certs/ca-certificates.crt`. I'm not sure what this means for macOS, where the system cert store is in the keychain?
