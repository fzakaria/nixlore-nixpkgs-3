From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.0rc3 -> 0.9.0rc4
Date: Tue, 04 Oct 2016 20:22:16 +0000
Message-ID: <19230.rc81844776@nixpkgs.nixlore.dev>
In-Reply-To: <19230.patch.5173cdb9cb15@nixpkgs.nixlore.dev>
References: <19230@nixpkgs.nixlore.dev> <19230.patch.5173cdb9cb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19230#discussion_r81844776
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
> @@ -61,22 +57,26 @@ pythonPackages.buildPythonApplication (rec {
> [...]
>      sed -i.bak -e '69,84d' buildbot/test/unit/test_www_config.py
> +
> +    # un-hardcode path to tail
> +    sed -i.bak 's|/usr/bin/tail|tail|' buildbot/scripts/logwatcher.py
>    '';
>  
>    postFixup = ''
> -    buildPythonPath "$out"

why are you building a wrapper manually? That shouldn't be necessary, since `buildPythonApplication` already does that.
