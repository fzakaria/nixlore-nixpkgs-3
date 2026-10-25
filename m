From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Sun, 25 Oct 2026 11:33:09 +0000
Message-ID: <576743.rc4370680827@nixpkgs.nixlore.dev>
In-Reply-To: <576743.patch.ad34c27eb9c6@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.patch.ad34c27eb9c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4370680827
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025113309.N5Z-Pzh_L-tYyz3l9L3OMbdKi8VJhzfFTj86JUaZWPo@z>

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
