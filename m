From: "clementgallois" <clementgallois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn: disable Python metadata check
Date: Sat, 26 Dec 2026 11:57:53 +0000
Message-ID: <607213.rc5060361738@nixpkgs.nixlore.dev>
In-Reply-To: <607213.rc5060180058@nixpkgs.nixlore.dev>
References: <607213@nixpkgs.nixlore.dev> <607213.rc5060180058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607213#discussion_r5060361738
X-GitHub-Login: clementgallois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix

I don't think we should rename the proton-vpn attribute here, since package.nix also dispatches to darwin.nix (which isn't a GTK app and whose updateScript expects proton-vpn). Changing only pname in linux.nix avoids breaking the unified attribute.
