From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.typing-extensions: init at 3.6.5
Date: Tue, 05 Jun 2018 07:20:35 +0000
Message-ID: <40983.rc192969823@nixpkgs.nixlore.dev>
In-Reply-To: <40983.patch.7a91b25dd9ff@nixpkgs.nixlore.dev>
References: <40983@nixpkgs.nixlore.dev> <40983.patch.7a91b25dd9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40983#discussion_r192969823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "3.6.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "09xxykw8mk30r0g33r2gy5qlqw3sqj5vkp6h7nh0flp59hxqw2hw";
> +  };
> +
> +  checkInputs = if isPy3k then [] else [ typing ];

`lib.optional (!isPy3k) typing`
