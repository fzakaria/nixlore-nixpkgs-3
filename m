From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Mon, 20 Aug 2018 11:13:19 +0000
Message-ID: <45003.c414280982@nixpkgs.nixlore.dev>
In-Reply-To: <45003@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#issuecomment-414280982
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij One thing I found when poking at the networkd version of this is that currently the default broadcast address changes when you toggle `networking.useNetworkd` - it's "0.0.0.0" under scripts and the highest address under networkd. That inconsistency seems undesirable.
