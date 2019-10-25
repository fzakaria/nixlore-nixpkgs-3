From: "jhenahan" <jhenahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4v: explicitly depend on openssl 1.0 series
Date: Fri, 25 Oct 2019 13:06:09 +0000
Message-ID: <71301.c546345934@nixpkgs.nixlore.dev>
In-Reply-To: <71301@nixpkgs.nixlore.dev>
References: <71301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71301#issuecomment-546345934
X-GitHub-Login: jhenahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would this be more flexible in the face of OpenSSL/p4v updates if it were just
```
p4v = libsForQt5.callPackage ../applications/version-management/p4v { openssl = pkgs.openssl_1_0_2; };
```
at the `top-level/all-packages.nix` or something like that? I'm mainly picturing what happens if p4v gets updated to use the 1.1 series.
