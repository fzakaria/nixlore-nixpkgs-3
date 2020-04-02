From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catcli: init at 0.5.13
Date: Thu, 02 Apr 2020 09:41:31 +0000
Message-ID: <84078.rc402183915@nixpkgs.nixlore.dev>
In-Reply-To: <84078.patch.aa84e476da8d@nixpkgs.nixlore.dev>
References: <84078@nixpkgs.nixlore.dev> <84078.patch.aa84e476da8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84078#discussion_r402183915
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/catcli/default.nix b/pkgs/tools/filesystems/catcli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "04mrkqmm2c8fhi1h1hddc4yh3dqhcvkmcwzhj0ggn34v7wavgb5i";
> +  };
> +
> +  propagatedBuildInputs = [ docopt anytree ];
> +
> +  postPatch = '' patchShebangs . '';

what necessitated this?
it seems to work without it (though i am not familiar with this tool)
