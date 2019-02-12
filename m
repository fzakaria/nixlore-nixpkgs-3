From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New package for `yubikey-manager-qt`
Date: Tue, 12 Feb 2019 22:22:16 +0000
Message-ID: <55587.rc256172098@nixpkgs.nixlore.dev>
In-Reply-To: <55587.rc255731913@nixpkgs.nixlore.dev>
References: <55587@nixpkgs.nixlore.dev> <55587.rc255731913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55587#discussion_r256172098
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  # support that the yubicommon library uses to load libykpers
> +  postInstall = ''
> +    buildPythonPath "$pythonPath"
> +
> +    wrapProgram $out/bin/ykman-gui \
> +      --prefix PYTHONPATH : "$program_PYTHONPATH" \
> +      --prefix LD_PRELOAD : "${yubikey-personalization}/lib/libykpers-1.so" \
> +      --prefix LD_LIBRARY_PATH : "${stdenv.lib.getLib pcsclite}/lib:${yubikey-personalization}/lib" \

Again, isn't `pcsclite` a dependency (and shouldn't be added using `LD_LIBRARY_PATH`)? Also I'm not sure if `LD_PRELOAD` is actually needed.
