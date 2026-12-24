From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neutarr: init at 1.12.0
Date: Thu, 24 Dec 2026 15:10:03 +0000
Message-ID: <606896.rc5047608408@nixpkgs.nixlore.dev>
In-Reply-To: <606896.patch.b457b3ff607c@nixpkgs.nixlore.dev>
References: <606896@nixpkgs.nixlore.dev> <606896.patch.b457b3ff607c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606896#discussion_r5047608408
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224151003.vrhbYiAZP0AePQFqcumMQ8teB-3xO411FWyROqSEeK8@z>

> diff --git a/pkgs/by-name/ne/neutarr/package.nix b/pkgs/by-name/ne/neutarr/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    runHook preCheck
> +    "${python.interpreter}" -m unittest discover -s tests
> +    runHook postCheck
> +  '';

If this package has python bindings, please build them in a separate python module
