From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2019.2.0 -> 3000.2
Date: Tue, 28 Apr 2020 21:46:59 +0000
Message-ID: <85561.rc416943915@nixpkgs.nixlore.dev>
In-Reply-To: <85561.patch.435713eac223@nixpkgs.nixlore.dev>
References: <85561@nixpkgs.nixlore.dev> <85561.patch.435713eac223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85561#discussion_r416943915
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
> @@ -1,21 +1,38 @@
> [...]
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      # Can be unpinned once https://github.com/saltstack/salt/issues/56007 is resolved
> +      msgpack = super.msgpack.overridePythonAttrs (
> +        oldAttrs: {
> +          version = "0.6.2";
> +          src = oldAttrs.src.override {
> +            version = "0.6.2";

```suggestion
          src = oldAttrs.src.override {
            inherit version;
```
