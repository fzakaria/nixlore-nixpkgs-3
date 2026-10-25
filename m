From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitos: init at 0.3.0
Date: Sun, 25 Oct 2026 11:33:09 +0000
Message-ID: <576743.rc4370680827@nixpkgs.nixlore.dev>
In-Reply-To: <576743.patch.900a006b644a@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.patch.900a006b644a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4370680827
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025113309.-oSWZlXz8T7xxpBYOa3GEBOMLXn6A_7sAvp0d3na574@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +        for grammar in config["grammar"]:
> +            name = grammar["name"]
> +            if name in excluded:
> +                continue
> +            built = name.replace("_", "-") + ext
> +            if not os.path.exists(built):
> +                sys.exit(f"grammar {name} from languages.toml was not built")
> +            os.rename(built, name + ext)

Nit: I think separating this out with `pkgs.writers.writePython3Bin` would make it easier to read.
