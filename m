From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osxsnarf: init at 0.1.0
Date: Sat, 28 Sep 2019 16:17:53 +0000
Message-ID: <69304.rc329316543@nixpkgs.nixlore.dev>
In-Reply-To: <69304.patch.280b203e723a@nixpkgs.nixlore.dev>
References: <69304@nixpkgs.nixlore.dev> <69304.patch.280b203e723a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69304#discussion_r329316543
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/osxsnarf/default.nix b/pkgs/os-specific/darwin/osxsnarf/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "eraserhd";
> +    repo = "osxsnarf";
> +    rev = "v${version}";
> +    sha256 = "1vpg39mpc5avnv1j0yfx0x2ncvv38slmm83zv6nmm7alfwfjr2ss";
> +  };
> +
> +  buildInputs = [ plan9port darwin.apple_sdk.frameworks.Carbon ];
> +  makeFlags = [ "prefix=$(out)" ];

probably doesn't matter, but I believe this is, "more correct"
```suggestion
  makeFlags = [ "prefix=${placeholder "out"}" ];
```
