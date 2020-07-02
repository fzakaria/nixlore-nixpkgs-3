From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: init at 0.6.3
Date: Thu, 02 Jul 2020 06:35:54 +0000
Message-ID: <86495.rc448778340@nixpkgs.nixlore.dev>
In-Reply-To: <86495.patch.6f460a74a175@nixpkgs.nixlore.dev>
References: <86495@nixpkgs.nixlore.dev> <86495.patch.6f460a74a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86495#discussion_r448778340
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  # Some tests require networking
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Cross-platform Text Expander written in Rust";
> +    homepage = "https://espanso.org";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
This should probably be gpl3Plus, since the source files have the *either version 3 of the License, or (at your option) any later version* wording.
