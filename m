From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pythonPackages.pyscf: init at 1.7.1
Date: Tue, 31 Mar 2020 18:31:26 +0000
Message-ID: <78872.rc401126735@nixpkgs.nixlore.dev>
In-Reply-To: <78872.patch.a5e4fc6efaed@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev> <78872.patch.a5e4fc6efaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872#discussion_r401126735
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -0,0 +1,164 @@
> [...]
> +  pythonImportsCheck = [ "pyscf" ];
> +
> +  checkInputs = [ nose nose-exclude ];
> +  # from source/.travis.yml, mostly
> +  # Tests take about 30 mins to run
> +  preCheck = ''
> +    # HACK: Move compiled libraries to test dir so pyscf import mechanism can find them
> +    cp ./dist/tmpbuild/pyscf/pyscf/lib/*.so ./pyscf/lib/

this might not be needed anymore, the `pythonImportsCheck` hook was patched so it would not change PWD to $out
