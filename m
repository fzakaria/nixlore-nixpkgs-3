From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechatScripts.weechat-matrix: unstable-2019-11-10 -> unstable-2020-01-21
Date: Mon, 10 Feb 2020 08:48:53 +0000
Message-ID: <79669.rc376927596@nixpkgs.nixlore.dev>
In-Reply-To: <79669.patch.1268ee41fdd6@nixpkgs.nixlore.dev>
References: <79669@nixpkgs.nixlore.dev> <79669.patch.1268ee41fdd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79669#discussion_r376927596
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
> @@ -38,10 +53,18 @@ in buildPythonPackage {
> [...]
>      substituteInPlace $out/bin/matrix_upload \
> -      --replace '/usr/bin/env -S python3 -u' '${matrixUploadPython}/bin/python -u' 
> -  
> +      --replace '/usr/bin/env -S python3' '${scriptPython}/bin/python'
> +    substituteInPlace $out/bin/matrix_sso_helper \
> +      --replace '/usr/bin/env -S python3' '${scriptPython}/bin/python'
> +    substituteInPlace $out/bin/matrix_decrypt \
> +      --replace '/usr/bin/env python3' '${scriptPython}/bin/python'

This looks copy-pasted, could have a single loop with sed here, or a loop and a single substitute, but it's not that much of a problem with three scripts yet
