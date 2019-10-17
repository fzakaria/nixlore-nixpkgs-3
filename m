From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytmx: init at 3.21.7
Date: Thu, 17 Oct 2019 00:09:33 +0000
Message-ID: <71258.rc335762059@nixpkgs.nixlore.dev>
In-Reply-To: <71258.patch.8ca9caac9a7c@nixpkgs.nixlore.dev>
References: <71258@nixpkgs.nixlore.dev> <71258.patch.8ca9caac9a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71258#discussion_r335762059
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit version;
> +    pname = "PyTMX";
> +    sha256 = "19wgjdhkzzi2kpnba6xpr29b24dqy3nhdvcfardfm738mzxc3sgn";
> +  };
> +
> +  propagatedBuildInputs = [ pygame pyglet pysdl2 six ];
> +
> +  meta = {

just a personal preference, but what I commonly see:
```suggestion
  meta = with lib; {
```
