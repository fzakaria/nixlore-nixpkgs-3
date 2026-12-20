From: "dnlzro" <dnlzro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dprint-plugins: update plugins and build from source
Date: Sun, 20 Dec 2026 13:53:39 +0000
Message-ID: <604954.rc4993264658@nixpkgs.nixlore.dev>
In-Reply-To: <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
References: <604954@nixpkgs.nixlore.dev> <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604954#discussion_r4993264658
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220135339.6XGvIVoD3O0jJzfwjXEs3GZLZ6pl9zG9Xkyfernpads@z>

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -1,151 +1,183 @@
> [...]
> +        return True
> +
> +    p = plugins.get(pname, {})
> +    if p.get("version") == e["version"] and p.get("cargoHash"):
> +        print(f"Skipping {pname} (already at {e['version']})")
> +        return True
> +
> +    owner, repo = e["repoUrl"].split("/")[-2:]

Strip trailing slash if present, like `match_pname` above:

```suggestion
    owner, repo = e["repoUrl"].rstrip("/").split("/")[-2:]
```
