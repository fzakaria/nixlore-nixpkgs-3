From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Sat, 05 Jan 2019 12:07:59 +0000
Message-ID: <53261.rc245475969@nixpkgs.nixlore.dev>
In-Reply-To: <53261.rc244908357@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.rc244908357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r245475969
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "603d768c2b56c0238ee0abc9fb54ffb7cfac7573ffc484db3d94e211e9cf5453";
> +  };
> +  name = "ledger-autosync";
> +  propagatedBuildInputs = with python3Packages ;
> +   [ asn1crypto beautifulsoup4 cffi cryptography entrypoints fuzzywuzzy idna jeepney
> +     keyring lxml mock nose ofxclient ofxhome ofxparse pbr pycparser secretstorage six ];
> +
> +  doCheck = false; # Checks require ledger as a python package

So is it ok then to just leave the `doCheck = false;` there?
