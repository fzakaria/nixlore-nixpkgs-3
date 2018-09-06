From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: add zsh completion
Date: Thu, 06 Sep 2018 03:10:59 +0000
Message-ID: <46034.rc215483752@nixpkgs.nixlore.dev>
In-Reply-To: <46034.rc215355018@nixpkgs.nixlore.dev>
References: <46034@nixpkgs.nixlore.dev> <46034.rc215355018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46034#discussion_r215483752
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
> @@ -46,6 +46,10 @@ in with python.pkgs; buildPythonApplication rec {
>    nativeBuildInputs = [ setuptools_scm pkgs.glibcLocales ];
>    checkInputs = [ pytest ];
>  
> +  postInstall = ''
> +    install -D misc/__khal $out/share/zsh/site-functions/__khal

I think so, at least it gets picked up by zsh, I suppose it just needs to start with _ .
