From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jd-gui: 1.4.0 -> 1.6.5
Date: Fri, 13 Dec 2019 10:06:57 +0000
Message-ID: <75546.rc357569977@nixpkgs.nixlore.dev>
In-Reply-To: <75546.patch.bc5f25a71411@nixpkgs.nixlore.dev>
References: <75546@nixpkgs.nixlore.dev> <75546.patch.bc5f25a71411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75546#discussion_r357569977
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jd-gui/default.nix b/pkgs/tools/security/jd-gui/default.nix
> @@ -59,42 +52,37 @@ let
> [...]
> +    cp ${jar} ${outJar}
> +    cp ${src}/src/linux/resources/jd_icon_128.png $out/share/icons/hicolor/128x128/apps/jd-gui.png
> 
>      cat > $out/bin/jd-gui <<EOF
>      #!${runtimeShell}
>      export JAVA_HOME=${jre}
> -    ${jre}/bin/java -jar ${jar} $@
> +    ${jre}/bin/java -jar ${outJar} \$@

Could use `exec` here and quote `"$@"`:

```bash
exec ${jre}/bin/java -jar ${outJar} "\$@"
```
