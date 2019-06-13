From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clinfo: init at 2.2.18.04.06
Date: Thu, 13 Jun 2019 19:10:13 +0000
Message-ID: <62872.rc293535326@nixpkgs.nixlore.dev>
In-Reply-To: <62872.patch.fc9e3b693831@nixpkgs.nixlore.dev>
References: <62872@nixpkgs.nixlore.dev> <62872.patch.fc9e3b693831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62872#discussion_r293535326
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/clinfo/default.nix b/pkgs/tools/system/clinfo/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/Oblomov/${pname}/archive/${version}.tar.gz";
> +    sha256 = "f77021a57b3afcdebc73107e2254b95780026a9df9aa4f8db6aff11c03f0ec6c";
> +  };
> +
> +  buildInputs = [ ocl-icd opencl-headers ];
> +
> +  NIX_LDFLAGS = [ "-lOpenCL" ];

Why is this necessary? They appear to already be setting it https://github.com/Oblomov/clinfo/blob/9d3f66f603d1e76173ed42be1d9181c991fb4226/Makefile#L43
