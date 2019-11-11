From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Mon, 11 Nov 2019 08:26:37 +0000
Message-ID: <60182.rc344600121@nixpkgs.nixlore.dev>
In-Reply-To: <60182.patch.2bf8cccc0d88@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev> <60182.patch.2bf8cccc0d88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#discussion_r344600121
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/grip-search/default.nix b/pkgs/tools/text/grip-search/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sc0ty";
> +    repo = "grip";
> +    rev = "v${version}";
> +    sha256 = "0bkqarylgzhis6fpj48qbifcd6a26cgnq8784hgnm707rq9kb0rx";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig cmake ];

```suggestion
  nativeBuildInputs = [ pkgconfig cmake catch2 ];
  
  doCheck = true;
```

Please verify, but I think this should enable the test suite. At least that's what was done in #72893
