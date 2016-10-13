From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homeassistant: [WIP] init at 0.30.2
Date: Thu, 13 Oct 2016 11:04:24 +0000
Message-ID: <19508.rc83191740@nixpkgs.nixlore.dev>
In-Reply-To: <19508.patch.ff2fdfc3be56@nixpkgs.nixlore.dev>
References: <19508@nixpkgs.nixlore.dev> <19508.patch.ff2fdfc3be56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19508#discussion_r83191740
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -30195,4 +30233,162 @@ in modules // {
> [...]
> +  homeassistant = buildPythonApplication rec {
> +    name = "${pname}-${version}";
> +    pname = "homeassistant";
> +    version = "0.30.2";
> +
> +    disabled = !isPy3k;
> +
> +    outputs = [ "out" ];

why do you specify `outputs` when you only have the default output? This can be removed.
