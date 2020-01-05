From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Wikidpad: init at WikidPad-2-3-beta13_01
Date: Sun, 05 Jan 2020 17:35:49 +0000
Message-ID: <57835.rc363106803@nixpkgs.nixlore.dev>
In-Reply-To: <57835.patch.b0b48bee5448@nixpkgs.nixlore.dev>
References: <57835@nixpkgs.nixlore.dev> <57835.patch.b0b48bee5448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57835#discussion_r363106803
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wikidpad/2.3.nix b/pkgs/applications/office/wikidpad/2.3.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # example: nix-shell -p nix-prefetch-github --run 'nix-prefetch-github WikidPad WikidPad --rev WikidPad-2-3-beta13_01 > wikidpad_2_3.json' 
> +  src = fetchGitHubJSON ./wikidpad_2_3.json;
> +  rev = src.rev;
> +
> +  python = (python27.withPackages (p: with p; [ wxPython ]));
> +in
> +  stdenv.mkDerivation {
> +    name = "wikidpad-${rev}";

```suggestion
    pname = "wikidpad";
```
