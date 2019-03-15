From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT version mismatch error
Date: Fri, 15 Mar 2019 02:34:01 +0000
Message-ID: <37864.c473136560@nixpkgs.nixlore.dev>
In-Reply-To: <37864@nixpkgs.nixlore.dev>
References: <37864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37864#issuecomment-473136560
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `nix-store --query --referrers $(readlink -f $path)`. But it is almost always better to upgrade all packages together when possible (even if just to reduce a number of versions in the store after GC).
