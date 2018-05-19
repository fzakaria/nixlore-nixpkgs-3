From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geojson: init at 2.3.0
Date: Sat, 19 May 2018 10:03:59 +0000
Message-ID: <40762.rc189430614@nixpkgs.nixlore.dev>
In-Reply-To: <40762.rc189429736@nixpkgs.nixlore.dev>
References: <40762@nixpkgs.nixlore.dev> <40762.rc189429736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40762#discussion_r189430614
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "06ihcb8839zzgk5jcv18kc6nqld4hhj3nk4f3drzcr8n8893v1y8";
> +  };
> +
> +  # test_unicode_properties fails for Python 3

This is a common issue described in the Nixpkgs manual:

> Unicode issues can typically be fixed by including glibcLocales in ~buildInputs~ checkInputs and exporting LC_ALL=en_US.utf-8.
