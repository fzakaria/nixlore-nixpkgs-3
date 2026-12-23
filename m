From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Wed, 23 Dec 2026 18:53:56 +0000
Message-ID: <471466.c8004849597@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-8004849597
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223185356.ytKOaGkEsj-xlCp7DVO00bcYIOhLwjOBN1hCjSFRS5w@z>

Breaks oauth2-proxy: `proxy_set_header_redefinition` https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/oauth2-proxy-nginx.nix#L104-L106 @Swarsel 

And lemmy: `proxy_set_header_redefinition` https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L281-L283; `if_is_evil` https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L265-L273 @happysalada @lucasew
