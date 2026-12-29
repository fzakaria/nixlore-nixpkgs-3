From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Tue, 29 Dec 2026 02:29:28 +0000
Message-ID: <553364.rc5081179395@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580423314@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580423314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5081179395
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229022928.0metpzEwwlbCWcEjJaVt9C1IcdSAbhBtdoGUrqdVwNg@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +    ```
> +  */
> +  optionToDoc' =
> +    {
> +      mode ? "input",
> +    }:
> +    assert elem mode [
> +      "input"

yeah agreed, `settings` (freeform json/toml/yaml) and `extraConfig` strings can't really be typed beyond what the nix module itself declares - i think that's just a limitation of what `lib/options.nix` has access to, and downstream form tools would have to handle or enrich those on their side
