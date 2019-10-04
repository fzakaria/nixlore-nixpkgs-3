From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hachoir: init at 3.1.1
Date: Fri, 04 Oct 2019 10:41:08 +0000
Message-ID: <70354.rc331441964@nixpkgs.nixlore.dev>
In-Reply-To: <70354.rc331281744@nixpkgs.nixlore.dev>
References: <70354@nixpkgs.nixlore.dev> <70354.rc331281744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70354#discussion_r331441964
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

I'm aware of that. Maybe hachoir-wx should be made into a separate nix package then. I'd like to avoid installing hachoir-wx and then have it raise an exception if wxPython is not installed. Same for hachoir-urwid. I'll look into how optional dependencies are handled by nix.
