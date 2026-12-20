From: "dnlzro" <dnlzro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dprint-plugins: update plugins and build from source
Date: Sun, 20 Dec 2026 13:52:00 +0000
Message-ID: <604954.rc4993258626@nixpkgs.nixlore.dev>
In-Reply-To: <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
References: <604954@nixpkgs.nixlore.dev> <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604954#discussion_r4993258626
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220135200.iri8-7Tu1HOVhgXgB_OZx-UrUw4OZ3d_Cm1wJZy3vhU@z>

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -1,151 +1,183 @@
> [...]
> +def get_cargo_hash(pname, plugins):
> +    print(f"Building {pname} to get cargoHash...")
> +    plugins[pname]["cargoHash"] = FAKE_HASH
> +    save_plugins(plugins)
> +
> +    try:
> +        subprocess.check_output(
> +            ["nix-build", "-A", f"dprint-plugins.{pname}", "--no-out-link"],

Building the full package realizes unrelated build/check dependencies (`dprint`, `lld`, `rustc`, etc.) and risks matching a `got: sha256-...` from another FOD if something else fails. 

Targeting `.cargoDeps` instead builds only the `fetchCargoVendor` FOD:

```suggestion
            ["nix-build", "-A", f"dprint-plugins.{pname}.cargoDeps", "--no-out-link"],
```
