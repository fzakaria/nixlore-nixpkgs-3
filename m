From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_custom should accept a list of kernel patches
Date: Mon, 12 Nov 2018 01:28:26 +0000
Message-ID: <50241.c437725778@nixpkgs.nixlore.dev>
In-Reply-To: <50241@nixpkgs.nixlore.dev>
References: <50241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50241#issuecomment-437725778
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like for this kind of more advanced stuff you should directly use ` linuxPackagesFor (pkgs.linuxManualConfig {` or instead forward all arguments` { ... } @ args:  ... pkgs.linuxManualConfig { inherit args; }`, the function being small, it should be easy for its users to look for what parameters are available.
