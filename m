From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kupfer: fix broken build
Date: Sat, 04 May 2019 15:07:43 +0000
Message-ID: <60915.rc280984765@nixpkgs.nixlore.dev>
In-Reply-To: <60915.patch.fc32b49933ed@nixpkgs.nixlore.dev>
References: <60915@nixpkgs.nixlore.dev> <60915.patch.fc32b49933ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60915#discussion_r280984765
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kupfer/default.nix b/pkgs/applications/misc/kupfer/default.nix
> @@ -30,6 +30,8 @@ buildPythonApplication rec {
>    buildInputs = [ hicolor-icon-theme docutils libwnck3 keybinder3 ];
>    propagatedBuildInputs = [ pygobject3 gtk3 pyxdg dbus-python pycairo ];
>  
> +  strictDeps = false;

Could you also add a comment with explanation, pointing to https://github.com/NixOS/nixpkgs/issues/56943
