From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add tootstream
Date: Wed, 27 May 2020 16:05:10 +0000
Message-ID: <65187.rc431262098@nixpkgs.nixlore.dev>
In-Reply-To: <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
References: <65187@nixpkgs.nixlore.dev> <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65187#discussion_r431262098
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mastodonpy/default.nix b/pkgs/development/python-modules/mastodonpy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  propagatedBuildInputs = [ decorator six requests pytz dateutil python_magic ];
> +
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    py.test
> +  '';

this should remove the auto injection of pytest arguments
```suggestion
  checkPhase = ''
    rm pytest.ini
    py.test
  '';
```
