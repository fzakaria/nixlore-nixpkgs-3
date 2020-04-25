From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Init privacyIDEA packages and modules
Date: Sat, 25 Apr 2020 00:11:41 +0000
Message-ID: <85687.rc414929070@nixpkgs.nixlore.dev>
In-Reply-To: <85687.patch.f1f0e82c5093@nixpkgs.nixlore.dev>
References: <85687@nixpkgs.nixlore.dev> <85687.patch.f1f0e82c5093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85687#discussion_r414929070
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/privacyidea/default.nix b/pkgs/servers/privacyidea/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    defusedxml croniter flask_migrate pyjwt configobj sqlsoup pillow
> +    python-gnupg passlib pyopenssl beautifulsoup4 smpplib flask-babel
> +    ldap3 huey pyyaml qrcode oauth2client requests lxml cbor2 psycopg2
> +  ];
> +
> +  checkInputs = [ openssl mock pytest responses testfixtures ];
> +  # issues with hardware token tests
> +  doCheck = false;

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
