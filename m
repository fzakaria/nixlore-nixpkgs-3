From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override package version help
Date: Fri, 19 May 2017 11:02:03 +0000
Message-ID: <25912.c302674171@nixpkgs.nixlore.dev>
In-Reply-To: <25912@nixpkgs.nixlore.dev>
References: <25912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25912#issuecomment-302674171
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured I wouldn't need to pass the src in again since it uses the core_version variable to determine the source...
`
src = fetchurl {
    urls = [ "https://bitcoin.org/bin/bitcoin-core-${core_version}/bitcoin-${version}.tar.gz"
             "mirror://sourceforge/bitcoin/Bitcoin/bitcoin-${core_version}/bitcoin-${version}.tar.gz"
];
`
But like you said, when I pass the src explicitly it installs the version I'm asking for... any reason why passing the src is required like this when the original .nix expression sets it from the variables I am trying to override?
