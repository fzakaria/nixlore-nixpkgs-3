From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krb5: 1.15.2 -> 1.17
Date: Wed, 24 Apr 2019 21:29:02 +0000
Message-ID: <56182.c486434092@nixpkgs.nixlore.dev>
In-Reply-To: <56182@nixpkgs.nixlore.dev>
References: <56182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56182#issuecomment-486434092
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to advocate for backporting this to 19.03. I've got a mixed environment of machines running 19.03 (for some servers, including my KDC) and unstable (mostly for workstations).  User auth is handled using keys and certificates on Yubikeys. In this environment, [freshness tokens](https://web.mit.edu/kerberos/krb5-latest/doc/formats/freshness_token.html) provide some significant additional security and I'd like to require them. However, I can't do that without having everything run 1.17 and I'd prefer not to move all my machines to unstable. I've successfully overridden just the kerberos packages in 19.03 and that seems to work but taking that approach requires a mass rebuild on every change to 19.03 because (I think) the curl in stdenv has a dependency on these libraries.
