From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Tue, 12 Nov 2019 10:26:50 +0000
Message-ID: <72889.rc345124534@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc345113984@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc345113984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r345124534
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lorri/default.nix b/nixos/tests/lorri/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    imports = [ ../../modules/profiles/minimal.nix ];
> +    environment.systemPackages = [ pkgs.lorri ];
> +  };
> +
> +  testScript = ''
> +    # Copy files over
> +    machine.execute(
> +        """echo '${builtins.readFile ./fake-shell.nix}' > shell.nix"""

`fake-shell.nix` contains single `"` quotes and is inserted into this file using `readFile`, so I need to keep the triple quotes to make sure the resulting Python is syntactically correct.
