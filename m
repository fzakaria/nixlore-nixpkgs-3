From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble building eclipse 3.5.2 in old nixpkgs from 2010 (aside: referencing "expired" binary caches)
Date: Thu, 14 Mar 2019 21:48:49 +0000
Message-ID: <57666.c473078316@nixpkgs.nixlore.dev>
In-Reply-To: <57666@nixpkgs.nixlore.dev>
References: <57666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57666#issuecomment-473078316
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is causing the problem, `http://nixos.org/tarballs` redirects to https before the tarballs.nixos.org redirect resulting in a https request while the bootstrap build can't fetch that yet.

https://github.com/NixOS/nixos-org-configurations/blob/517cabda83b1e0678e39e4dd8c221308e547d8ca/nixos-org/webserver.nix#L155-L157

/cc @grahamc
