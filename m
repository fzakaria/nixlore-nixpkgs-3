From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.11] aurral: fix date-dependent tests
Date: Thu, 17 Dec 2026 20:19:27 +0000
Message-ID: <603899.rc4968549263@nixpkgs.nixlore.dev>
In-Reply-To: <603899.patch.54210d2dc7e5@nixpkgs.nixlore.dev>
References: <603899@nixpkgs.nixlore.dev> <603899.patch.54210d2dc7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603899#discussion_r4968549263
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217201927.PdmGROCPni3m_42qqlwp-TXcAL3pES6XanP2Y1_Do5A@z>

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-F8Ua3NhkTB/4wkDq56R9nvGYRG4nKlldDfor9Gxf43w=";
>    };
>  
> +  patches = [ ./fix-listening-mixes-test.patch ];

```nix
patches = [
  (fetchpatch {
    url = "https://github.com/lklynet/aurral/commit/37b359b228daa762494390907ce25a25ad35cbd7.patch";
    includes = [ ".tests/discovery/mixes.test.ts" ];
    hash = "sha256-Oewo4H8wOBL4WSxWXxD+9tlKd+1nle68S4JbIOC70V0=";
  })
];
```

works
