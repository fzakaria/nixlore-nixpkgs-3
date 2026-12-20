From: "dnlzro" <dnlzro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dprint-plugins: update plugins and build from source
Date: Sun, 20 Dec 2026 13:57:35 +0000
Message-ID: <604954.rc4993283558@nixpkgs.nixlore.dev>
In-Reply-To: <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
References: <604954@nixpkgs.nixlore.dev> <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604954#discussion_r4993283558
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220135735.i1aPjFWQoEBAmdndfMhVaI6CMlQ450nV7rM_1CYoa0w@z>

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -1,151 +1,183 @@
> [...]
> +    c_hash = get_cargo_hash(pname, plugins)
> +    if c_hash:
> +        p["cargoHash"] = c_hash
> +        return True
> +
> +    p.pop("cargoHash", None)
> +    print(f"WARNING: Could not fetch cargoHash for {pname}. Source build broken.")
> +    return False

This only affects manual runs, but if `get_cargo_hash` fails, popping `cargoHash` and still calling `save_plugins` writes an entry that will fail Nix evaluation. If we instead restore the previous entry on failure, it keeps `plugins.json` valid:

```suggestion
    prev = plugins.get(pname)
    p = {
        "owner": owner,
        "repo": repo,
        "rev": rev,
        "hash": src_hash,
        "version": e["version"],
        "updateUrl": get_update_url(e["url"]),
        "description": e["description"].rstrip("."),
        "initConfig": {
            "configKey": e.get("configKey", ""),
            "configExcludes": e.get("configExcludes", []),
            "fileExtensions": e.get("fileExtensions", []),
        },
    }
    plugins[pname] = p

    c_hash = get_cargo_hash(pname, plugins)
    if c_hash:
        p["cargoHash"] = c_hash
        return True

    if prev is None:
        plugins.pop(pname, None)
    else:
        plugins[pname] = prev
    print(f"WARNING: Could not fetch cargoHash for {pname}. Source build broken.")
    return False
```
