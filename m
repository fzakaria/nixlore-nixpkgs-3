From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-vipaccess: init at 0.10.3
Date: Sun, 04 Aug 2019 10:37:08 +0000
Message-ID: <65570.rc310381104@nixpkgs.nixlore.dev>
In-Reply-To: <65570.patch.11fb28f305a3@nixpkgs.nixlore.dev>
References: <65570@nixpkgs.nixlore.dev> <65570.patch.11fb28f305a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65570#discussion_r310381104
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-vipaccess/default.nix b/pkgs/development/python-modules/python-vipaccess/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    lxml
> +    oath
> +    pycryptodome
> +    requests
> +  ];
> +
> +  # requires a network connection
> +  doCheck = false;

```
  checkInputs = [ pytest ];
  checkPhase = ''
    mv vipaccess vipaccess.hidden
    pytest tests/ -k 'not (test_check_token_detects_valid_totp_token
      or test_check_token_detects_valid_hotp_token
      or test_check_token_detects_invalid_token)'
  '';
```

(WFM on non-nixos linux x86_64 & macos 10.13, py2.7 & py3.7)
