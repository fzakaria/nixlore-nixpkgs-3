From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whitebophir: init at 1.7.0 (package and service)
Date: Tue, 12 Jan 2021 21:00:35 +0000
Message-ID: <85842.rc556091474@nixpkgs.nixlore.dev>
In-Reply-To: <85842.patch.deb9c1d027e8@nixpkgs.nixlore.dev>
References: <85842@nixpkgs.nixlore.dev> <85842.patch.deb9c1d027e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85842#discussion_r556091474
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/whitebophir/default.nix b/pkgs/servers/web-apps/whitebophir/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      cat <<EOF > $out/bin/whitebophir
> +      #!${stdenv.shell}
> +      exec ${nodejs}/bin/node $out_whitebophir/server/server.js
> +      EOF
> +      chmod +x $out/bin/whitebophir
> +    '';
> +
> +    meta = with stdenv.lib; {

```suggestion
    meta = with lib; {
```

See https://github.com/NixOS/nixpkgs/issues/108938
