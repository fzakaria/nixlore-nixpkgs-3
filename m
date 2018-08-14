From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotier doesn't add managed routes
Date: Tue, 14 Aug 2018 20:18:21 +0000
Message-ID: <45022.c413001967@nixpkgs.nixlore.dev>
In-Reply-To: <45022@nixpkgs.nixlore.dev>
References: <45022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45022#issuecomment-413001967
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it is because we need to also replace `ZT_LINUX_IP_COMMAND` in
https://github.com/zerotier/ZeroTierOne/blob/e75a093a8cd004856788032a3eb977c98359e9a6/osdep/ManagedRoute.cpp#L65
in a similar way as we currently already do in `LinuxEthernetTap.cpp`:
https://github.com/NixOS/nixpkgs/blob/22f35b975d5a1b5b3d9ce75dc67524686b99287b/pkgs/tools/networking/zerotierone/default.nix#L14
