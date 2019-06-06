From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechatScripts.weechat-otr: init at 1.9.2
Date: Thu, 06 Jun 2019 06:25:27 +0000
Message-ID: <62743.rc291034977@nixpkgs.nixlore.dev>
In-Reply-To: <62743.rc290963446@nixpkgs.nixlore.dev>
References: <62743@nixpkgs.nixlore.dev> <62743.rc290963446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62743#discussion_r291034977
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      sed -i "s!,'/usr/include/'!!" setup.py
> +    '';
> +  };
> +
> +  potr = pythonPackages.potr.overridePythonAttrs (oldAttrs: {
> +    propagatedBuildInputs = [ pycrypto ];
> +  });
> +in stdenv.mkDerivation rec {

I don't think there is a style guide for this. Scrolling through nixpkgs' manual brought up another `in stdenv.mkDerivation` in the same line. The [`let` example](https://nixos.org/nix/manual/#sect-let-expressions) in nix's manual does also continues on the same line.
