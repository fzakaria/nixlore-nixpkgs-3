From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diff_cover: init at 1.0.2
Date: Thu, 11 Jan 2018 08:28:04 +0000
Message-ID: <33715.rc160889472@nixpkgs.nixlore.dev>
In-Reply-To: <33715.patch.16cc4ff070a9@nixpkgs.nixlore.dev>
References: <33715@nixpkgs.nixlore.dev> <33715.patch.16cc4ff070a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33715#discussion_r160889472
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diff_cover/default.nix b/pkgs/development/python-modules/diff_cover/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "diff-cover";
> +    rev = "85c30959c8ed2aa3848f400095a2418f15bb7777";
> +    sha256 = "013jyzi4vag2b0x4axhxlyn05jb3vdfc0j1b460qxd368mrn74l1";
> +  };
> +
> +  propagatedBuildInputs = [ jinja2 jinja2_pluralize pygments six inflect ];
> +
> +  buildInputs = [ mock nose coverage pycodestyle flake8 pyflakes pylint pydocstyle git ];

test requirements go into `checkInputs`
