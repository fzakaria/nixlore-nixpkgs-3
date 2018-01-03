From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.4.1 -> 3.5.0
Date: Wed, 03 Jan 2018 17:56:57 +0000
Message-ID: <33367.rc159487386@nixpkgs.nixlore.dev>
In-Reply-To: <33367.rc159486542@nixpkgs.nixlore.dev>
References: <33367@nixpkgs.nixlore.dev> <33367.rc159486542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33367#discussion_r159487386
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/platformio/default.nix b/pkgs/development/python-modules/platformio/default.nix
> @@ -23,6 +23,13 @@ buildPythonPackage rec {
>  
>    patches = [ ./fix-searchpath.patch ];
>  
> +  postInstall = ''

you are right its no longer needed with the other fixes in place. earlier i was not seeing the lru getting linked in properly.
