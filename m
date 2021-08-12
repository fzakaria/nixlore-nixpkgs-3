From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guacamole: init at 0.9.14
Date: Thu, 12 Aug 2021 10:19:07 +0000
Message-ID: <48140.rc687581945@nixpkgs.nixlore.dev>
In-Reply-To: <48140.patch.1257035316f4@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev> <48140.patch.1257035316f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140#discussion_r687581945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/guacamole/default.nix b/pkgs/servers/guacamole/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/sbin/guacd --prefix LD_LIBRARY_PATH ":" $out/lib
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Clientless remote desktop gateway";
> +    homepage = "https://guacamole.incubator.apache.org/";
> +    maintainers = [ stdenv.lib.maintainers.tomberek ];

```suggestion
  meta = with lib; {
    description = "Clientless remote desktop gateway";
    homepage = "https://guacamole.incubator.apache.org/";
    maintainers = [ maintainers.tomberek ];
```
