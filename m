From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add enableStatic argument
Date: Fri, 22 Jun 2018 19:59:59 +0000
Message-ID: <42380.c399565295@nixpkgs.nixlore.dev>
In-Reply-To: <42380@nixpkgs.nixlore.dev>
References: <42380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42380#issuecomment-399565295
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the `libxml2Static` attribute from `all-packages.nix`. This sound good to me.
 
This PR is a first step which is nice, but in the case of this library, I think it would be better to always build the `static` output and patch the `libxml.la` file (to remove the `old_attribute`). Outputs would stay identical and the build time almost unchanged. The end user would just have to use `libxml2.static` and would not have to find how to get the static version of this lib.
It seems this also works well for `zlib/zlibStatic` but I don't know if this could also be applied for all other static libraries.
