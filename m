From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Init privacyIDEA packages and modules
Date: Tue, 21 Apr 2020 17:39:23 +0000
Message-ID: <85687.rc412358381@nixpkgs.nixlore.dev>
In-Reply-To: <85687.patch.f1f0e82c5093@nixpkgs.nixlore.dev>
References: <85687@nixpkgs.nixlore.dev> <85687.patch.f1f0e82c5093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85687#discussion_r412358381
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/privacyidea/ldap-proxy.nix b/pkgs/servers/privacyidea/ldap-proxy.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "privacyidea";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1kc1n9wr1a66xd5zvl6dq78xnkqkn5574jpzashc99pvm62dr24j";
> +  };
> +
> +  propagatedBuildInputs = [ twisted ldaptor configobj ];
> +  doCheck = false;

Why are the tests disabled? Include a comment in the expression explaining why the tests are disabled.
