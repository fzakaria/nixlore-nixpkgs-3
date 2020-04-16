From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upwork: init at 5.3.3-883
Date: Thu, 16 Apr 2020 19:43:49 +0000
Message-ID: <85396.rc409805670@nixpkgs.nixlore.dev>
In-Reply-To: <85396.patch.46ad12eb72d9@nixpkgs.nixlore.dev>
References: <85396@nixpkgs.nixlore.dev> <85396.patch.46ad12eb72d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85396#discussion_r409805670
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/upwork/default.nix b/pkgs/applications/misc/upwork/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    mv opt $out
> +    sed -e "s|/opt/|$out/opt/|g" -i $out/share/applications/upwork.desktop
> +
> +    wrapProgram $out/opt/Upwork/upwork \
> +      "''${gappsWrapperArgs[@]}" \
> +      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
> +      --prefix LD_LIBRARY_PATH : ${libPath}
> +  '';

please install the executable in the bin directory as well
```suggestion
      --prefix LD_LIBRARY_PATH : ${libPath}

    mkdir -p $out/bin
    ln -s $out/opt/Upwork/upwork $out/bin/upwork
  '';
```
