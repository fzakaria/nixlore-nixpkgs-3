From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Wed, 22 Apr 2020 13:35:31 +0000
Message-ID: <85690.rc412987787@nixpkgs.nixlore.dev>
In-Reply-To: <85690.rc412955456@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev> <85690.rc412955456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#discussion_r412987787
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/v4l2sink.nix b/pkgs/applications/video/obs-studio/v4l2sink.nix
> @@ -1,42 +1,49 @@
> [...]
> +  pluginPath = {
> +    i686-linux = "bin/32bit";
> +    x86_64-linux = "bin/64bit";
> +  }.${stdenv.targetPlatform.system} or (throw "Unsupported system: ${stdenv.targetPlatform.system}");
> +
> +  postInstall = ''
> +    mkdir -p $out/share/obs/obs-plugins/v4l2sink/$pluginPath
> +    ln -s $out/lib/obs-plugins/v4l2sink.so $out/share/obs/obs-plugins/v4l2sink/$pluginPath

Is that upstream thing or our packaging thing. If the former, why does the project not already do that?

Either way, the comment should be part of the expression.
