From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Sun, 17 May 2020 23:12:14 +0000
Message-ID: <85899.rc426315484@nixpkgs.nixlore.dev>
In-Reply-To: <85899.rc414522752@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.rc414522752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r426315484
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynput/default.nix b/pkgs/development/python-modules/pynput/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  propagatedBuildInputs = [ sphinx setuptools-lint xlib ];
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A library to control and monitor input devices";
> +    homepage = "https://github.com/moses-palmer/pynput";

I think @jonringer's comment that `buildPythonApplication` supplies it should resolve this point
