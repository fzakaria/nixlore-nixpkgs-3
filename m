From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adobe_flex_sdk: 4.0.0.14159 -> apache-flex-sdk: 4.16.1
Date: Fri, 01 Jun 2018 20:02:37 +0000
Message-ID: <41257.c393993970@nixpkgs.nixlore.dev>
In-Reply-To: <41257@nixpkgs.nixlore.dev>
References: <41257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41257#issuecomment-393993970
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built this locally. It turns out that `jre` is missing as a runtime dependency since most of the binaries call `java`. You can either patch all scripts to replace `java` with its full path in the nix store or wrap the programs calling it using `makeWrapper`.
