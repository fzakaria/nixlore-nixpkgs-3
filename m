From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove usage of isNull
Date: Mon, 29 Apr 2019 11:32:43 +0000
Message-ID: <60406.rc279326278@nixpkgs.nixlore.dev>
In-Reply-To: <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
References: <60406@nixpkgs.nixlore.dev> <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60406#discussion_r279326278
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -164,7 +164,7 @@ in
>  
>    config = mkIf config.services.cockroachdb.enable {
>      assertions = [
> -      { assertion = !cfg.insecure -> !(isNull cfg.certsDir);
> +      { assertion = !cfg.insecure -> (cfg.certsDir != null);

```suggestion
      { assertion = !cfg.insecure -> cfg.certsDir != null;
```
