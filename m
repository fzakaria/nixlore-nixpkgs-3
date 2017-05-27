From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] CoreFounation: 10.9 -> 10.10
Date: Sat, 27 May 2017 21:23:37 +0000
Message-ID: <26091.rc118829248@nixpkgs.nixlore.dev>
In-Reply-To: <26091.rc118810425@nixpkgs.nixlore.dev>
References: <26091@nixpkgs.nixlore.dev> <26091.rc118810425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26091#discussion_r118829248
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix b/pkgs/os-specific/darwin/apple-source-releases/ICU/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +      --replace 'shell xcodebuild -version -sdk' 'shell true' \
> +      --replace 'shell xcrun -sdk $(SDKPATH) -find' 'shell echo' \
> +      --replace /usr/local/bin/ /bin/ \
> +      --replace /usr/lib/ /lib/
> +  '';
> +
> +  preConfigure = ''
> +    makeFlagsArray=(DSTROOT=$out)

I totally forgot about `$(out)`,  was wondering why I had to use makeFlagsArray.
