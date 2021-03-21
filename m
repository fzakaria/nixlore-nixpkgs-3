From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashtop: init at 0.8.23
Date: Sun, 21 Mar 2021 20:14:59 +0000
Message-ID: <86673.rc598331356@nixpkgs.nixlore.dev>
In-Reply-To: <86673.patch.ddaa1ccaa421@nixpkgs.nixlore.dev>
References: <86673@nixpkgs.nixlore.dev> <86673.patch.ddaa1ccaa421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86673#discussion_r598331356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bashtop/default.nix b/pkgs/tools/system/bashtop/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildInputs = [ bash_5 curl lm_sensors procps sysstat ];
> +
> +  dontBuild = true;
> +  installPhase = ''
> +    install -Dm755 ${pname} $out/bin/${pname}
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
