From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hachoir: init at 3.1.1
Date: Fri, 04 Oct 2019 10:32:02 +0000
Message-ID: <70354.rc331439012@nixpkgs.nixlore.dev>
In-Reply-To: <70354.rc331281531@nixpkgs.nixlore.dev>
References: <70354@nixpkgs.nixlore.dev> <70354.rc331281531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70354#discussion_r331439012
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hachoir/default.nix b/pkgs/development/python-modules/hachoir/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, urwid
> +, wxPython_4_0
> +, six
> +, flake8

I'm also new to Nix. Thanks for replying. This part should only import flake8. It is listed as a dependency for running tests in `checkInputs`, which means it is not a runtime dependency, only buildtime.
