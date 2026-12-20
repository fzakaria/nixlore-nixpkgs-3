From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dprint-plugins: update plugins and build from source
Date: Sun, 20 Dec 2026 15:23:11 +0000
Message-ID: <604954.rc4993634500@nixpkgs.nixlore.dev>
In-Reply-To: <604954.rc4993258626@nixpkgs.nixlore.dev>
References: <604954@nixpkgs.nixlore.dev> <604954.rc4993258626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604954#discussion_r4993634500
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Great catch, building full dprint plugin is waste of time and resources as well.
