From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Wed, 28 Nov 2018 14:31:55 +0000
Message-ID: <48049.rc237106488@nixpkgs.nixlore.dev>
In-Reply-To: <48049.patch.1262a5ca975b@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev> <48049.patch.1262a5ca975b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#discussion_r237106488
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/roundcube.nix b/nixos/tests/roundcube.nix
> @@ -0,0 +1,28 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  testScript = ''
> +    $roundcube->start;
> +    $roundcube->waitForUnit("postgresql.service");
> +    $roundcube->waitForUnit("phpfpm-roundcube.service");

we should wait for nginx too
