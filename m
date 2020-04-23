From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oauth2_proxy: 3.2.0 -> 5.1.0
Date: Thu, 23 Apr 2020 09:43:56 +0000
Message-ID: <79840.c618299228@nixpkgs.nixlore.dev>
In-Reply-To: <79840@nixpkgs.nixlore.dev>
References: <79840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79840#issuecomment-618299228
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should backport removing OAuth2-proxy completely from NixOS 20.03. Given that the version with the security fix is backwards-incompatible with the version we ship (`3.2.0`)

i'm kind of uncomfortable that we're shipping a NixOS module that sets people up for open redirect attacks https://github.com/oauth2-proxy/oauth2-proxy/security/advisories/GHSA-qqxw-m5fj-f7gv
