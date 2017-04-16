From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dale: init at 20170416
Date: Sun, 16 Apr 2017 12:19:16 +0000
Message-ID: <24941.rc111683256@nixpkgs.nixlore.dev>
In-Reply-To: <24941.patch.da9a147b7bf8@nixpkgs.nixlore.dev>
References: <24941@nixpkgs.nixlore.dev> <24941.patch.da9a147b7bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24941#discussion_r111683256
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dale/default.nix b/pkgs/development/compilers/dale/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "9340841001425a4c0fc2dcccf77b356eccee6afb";
> +    sha256 = "1f9qmzmsigwyl8isbamnj1s0rl6jw1n6x9d0fk91ya1dasdndmff";
> +  };
> +
> +  buildInputs = [ cmake libffi llvm_35 ] ++
> +                stdenv.lib.optional doCheck perl;
> +
> +  prePatch = ''substituteInPlace ./t/src/include-test.dt --replace include-test-2.dt \

Nit: please format like this
```nix
let # ignore this
foo = ''
  lorem ipsum
''
```
