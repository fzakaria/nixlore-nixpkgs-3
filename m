From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 10:02:57 +0000
Message-ID: <54425.rc250536562@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r195941913@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r195941913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250536562
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    rm weasyprint/tests/test_{api,pdf,unicode}.py
> +    rm weasyprint/tests/test_layout/test_inline.py
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/weasyprint \
> +      --set LD_LIBRARY_PATH $LD_LIBRARY_PATH

That does not work if it's imported. You should instead use a patch and `substituteAll` to hardcode the paths here: https://github.com/Kozea/WeasyPrint/blob/v44/weasyprint/text.py#L235-L240.
