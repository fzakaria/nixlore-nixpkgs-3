From: "pmyjavec" <pmyjavec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-mfa: init at v0.0.12
Date: Sun, 23 Feb 2020 02:50:26 +0000
Message-ID: <80686.rc382958936@nixpkgs.nixlore.dev>
In-Reply-To: <80686.rc382958499@nixpkgs.nixlore.dev>
References: <80686@nixpkgs.nixlore.dev> <80686.rc382958499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80686#discussion_r382958936
X-GitHub-Login: pmyjavec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aws-mfa/default.nix b/pkgs/tools/security/aws-mfa/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ boto3 ];
> +
> +  meta = {
> +    description = "Easily manage your AWS Security Credentials when using Multi-Factor Authentication";
> +    homepage = "https://github.com/broamski/aws-mfa";
> +    license = with lib.licenses; [ mit ];

I think I tried this and it would blow up with some errors about functions not having arguments or some such.

I'm not really good with the language to be honest.
