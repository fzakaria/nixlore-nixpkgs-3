From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Fri, 03 Jul 2020 20:17:24 +0000
Message-ID: <84150.rc449696363@nixpkgs.nixlore.dev>
In-Reply-To: <84150.rc449688173@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev> <84150.rc449688173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#discussion_r449696363
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mirage/default.nix b/pkgs/applications/networking/instant-messengers/mirage/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  qmakeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  postInstall = ''
> +    buildPythonPath "$out $pythonPath"
> +    wrapProgram $out/bin/mirage \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \
> +      --prefix QML2_IMPORT_PATH : "${pyotherside}/${qtbase.qtQmlPrefix}"
> +  '';

If I do this, I get `! 13:15:58 | QQmlComponent: Component is not ready` as the only console output.

I tried, along with `dontWrapQtApps`, adding either `''${qtWrapperArgs[@]}"` or `"''${qtWrapperArgs[@]}"` and neither worked.
