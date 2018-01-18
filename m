From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fritzconnection: init at 0.6.5
Date: Thu, 18 Jan 2018 10:35:31 +0000
Message-ID: <33878.rc162303766@nixpkgs.nixlore.dev>
In-Reply-To: <33878.rc162006893@nixpkgs.nixlore.dev>
References: <33878@nixpkgs.nixlore.dev> <33878.rc162006893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33878#discussion_r162303766
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  propagatedBuildInputs = [ lxml requests tkinter ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Python-Tool to communicate with the AVM FritzBox using the TR-064 protocol";
> +    homepage = https://bitbucket.org/kbr/fritzconnection;
> +    license = licenses.mit;
> +    platforms = platforms.unix;

It is set correctly by `buildPython*` already. It should only be set in case a certain specific platform is not supported.
