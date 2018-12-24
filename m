From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snscrape: init at 0.1.3
Date: Mon, 24 Dec 2018 10:05:03 +0000
Message-ID: <52758.rc243808712@nixpkgs.nixlore.dev>
In-Reply-To: <52758.patch.e0ce23e0fde4@nixpkgs.nixlore.dev>
References: <52758@nixpkgs.nixlore.dev> <52758.patch.e0ce23e0fde4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52758#discussion_r243808712
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snscrape/default.nix b/pkgs/development/python-modules/snscrape/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  patches = [ 
> +    (fetchpatch {
> +      # Avoid (IP, UA)-keyed bans: https://github.com/JustAnotherArchivist/snscrape/pull/26
> +      url = "https://github.com/JustAnotherArchivist/snscrape/commit/1984110f785e64d993c391e88f67a8980b743f62.patch";
> +      sha256 = "00iagnxdlrlrj3yry6l16xjbra8p0dnl10m6rqhy8rp7i4zdjrmf";
> +    })

I don't think we should apply this patch before upstream does so.
