From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Sun, 06 Jan 2019 22:59:33 +0000
Message-ID: <53261.rc245526440@nixpkgs.nixlore.dev>
In-Reply-To: <53261.patch.92713b448ffb@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.patch.92713b448ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r245526440
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    secretstorage  
> +    six  
> +  ];  
> +  
> +  # Checks require ledger as a python package,
> +  # ledger does not support python3 while ledger-autosync requires it.
> +  checkInputs = with python3Packages; [ ledger hledger nose mock ];
> +  checkPhase = ''

Can we get a comment here also stating that we've omitted the `ledger-python` tests because they're broken?
It's for the same reason stated above but it's not obvious we're omitting a test here.
