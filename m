From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Sun, 02 Jun 2019 05:33:31 +0000
Message-ID: <62137.rc289626749@nixpkgs.nixlore.dev>
In-Reply-To: <62137.rc289532543@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev> <62137.rc289532543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#discussion_r289626749
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pympress/default.nix b/pkgs/applications/office/pympress/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  propagatedBuildInputs =  with python3Packages; [
> +    pycairo
> +    pygobject3
> +    python-vlc
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/pympress \

Yeah, `cDLL` works similarly to `dlopen`. The issue with environment variables is that they contaminate subprocesses, and that they need to be repeated in every consumer which is tiresome and breaks encapsulation.

Maintenance cost is quite minor in practice. The source code loading the library does not usually change very often and when it does it is good to be notified about the failure since it often indicates a switch to a different library version.

I do not think setting `LD_LIBRARY_PATH` behaves any differently in `nix-shell`. You would be running wrapped binary either way.
