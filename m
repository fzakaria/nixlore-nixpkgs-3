From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.0rc3 -> 0.9.0rc4
Date: Thu, 06 Oct 2016 14:42:06 +0000
Message-ID: <19230.rc82204504@nixpkgs.nixlore.dev>
In-Reply-To: <19230.rc81844776@nixpkgs.nixlore.dev>
References: <19230@nixpkgs.nixlore.dev> <19230.rc81844776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19230#discussion_r82204504
X-GitHub-Login: nand0p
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

yes, this is needed, otherwise buildbot does not start up. it just hangs with no output.
