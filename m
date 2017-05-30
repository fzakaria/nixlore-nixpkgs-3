From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Weechat plugin split
Date: Tue, 30 May 2017 18:04:46 +0000
Message-ID: <25274.rc119173077@nixpkgs.nixlore.dev>
In-Reply-To: <25274.patch.05f96bf376bc@nixpkgs.nixlore.dev>
References: <25274@nixpkgs.nixlore.dev> <25274.patch.05f96bf376bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25274#discussion_r119173077
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -1,81 +1,129 @@
> [...]
> +      availablePlugins = let
> +          simplePlugin = name: {pluginFile = "${weechat.${name}}/lib/weechat/plugins/${name}.so";};
> +        in rec {
> +          python = {
> +            pluginFile = "${weechat.python}/lib/weechat/plugins/python.so";
> +            withPackages = pkgsFun: (python // {
> +              extraEnv = ''
> +                export PYTHONHOME="${pythonPackages.python.withPackages pkgsFun}"

This is not going to work. `python.withPackages` uses itself `--set PYTHONHOME`.
