From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New package for `yubikey-manager-qt`
Date: Mon, 11 Feb 2019 23:06:46 +0000
Message-ID: <55587.rc255731913@nixpkgs.nixlore.dev>
In-Reply-To: <55587.patch.703e8763d5d0@nixpkgs.nixlore.dev>
References: <55587@nixpkgs.nixlore.dev> <55587.patch.703e8763d5d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55587#discussion_r255731913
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

Actually an appropriate ELF header is produced during the build. But I need to recheck this as soon as we got this working properly :)
