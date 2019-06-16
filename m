From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.azure-devops: init at 5.0.0b8
Date: Sun, 16 Jun 2019 07:02:08 +0000
Message-ID: <63187.rc294070601@nixpkgs.nixlore.dev>
In-Reply-To: <63187.patch.4a258000332a@nixpkgs.nixlore.dev>
References: <63187@nixpkgs.nixlore.dev> <63187.patch.4a258000332a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63187#discussion_r294070601
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-devops/default.nix b/pkgs/development/python-modules/azure-devops/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "1hssbmg53zkixnr5hj52arwyq2k06jygxm49py88nnlbkkhxhxaf";
> +  };
> +
> +  propagatedBuildInputs = [ msrest ];
> +
> +  # Tests are highly impure
> +  checkPhase = ''
> +    python -c 'import azure.devops.version; print(azure.devops.version.VERSION)'

${python.interpreter}
