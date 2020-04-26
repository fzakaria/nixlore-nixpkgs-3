From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bluepy: init at 1.3.0
Date: Sun, 26 Apr 2020 16:53:03 +0000
Message-ID: <86064.rc415352121@nixpkgs.nixlore.dev>
In-Reply-To: <86064.patch.9c716aa71a69@nixpkgs.nixlore.dev>
References: <86064@nixpkgs.nixlore.dev> <86064.patch.9c716aa71a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86064#discussion_r415352121
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bluepy/default.nix b/pkgs/development/python-modules/bluepy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "1v0wjy1rz0rbwghr1z3xhdm06lqn9iig6vr5j2wmymh3w6pysw9a";
> +  };
> +
> +  buildInputs = [ glib.dev ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  # tests try to access hardware
> +  doCheck = false;

better than no tests
```suggestion
  # tests try to access hardware
  checkPhase = ''
    $out/bin/blescan -- help > /dev/null
    $out/bin/sensortag -- help > /dev/null
    $out/bin/thengy52 -- help > /dev/null
  '';
  pythonImportsCheck = [ "bluepy" ];
```
