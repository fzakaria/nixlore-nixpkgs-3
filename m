From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxv: init at 0.6.0
Date: Mon, 13 Jan 2020 20:48:34 +0000
Message-ID: <77641.rc366020203@nixpkgs.nixlore.dev>
In-Reply-To: <77641.rc366008979@nixpkgs.nixlore.dev>
References: <77641@nixpkgs.nixlore.dev> <77641.rc366008979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77641#discussion_r366020203
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rxv/default.nix b/pkgs/development/python-modules/rxv/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "rxv";
> +  version = "0.6.0";
> +
> +  propagatedBuildInputs = [ defusedxml requests ];
> +
> +  # Looks like the tests require networking
> +  doCheck = false;

Oh, that again. Thanks.
