From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Fri, 08 Nov 2019 15:34:15 +0000
Message-ID: <72889.rc344231578@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc343180509@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc343180509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r344231578
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [ pkgs.nix pkgs.direnv pkgs.which ];
> +  buildInputs =
> +    stdenv.lib.optionals stdenv.isDarwin [ CoreServices Security cf-private ];
> +
> +  cargoSha256 = "1daff4plh7hwclfp21hkx4fiflh9r80y2c7k2sd3zm4lmpy0jpfz";
> +
> +  # Note that https://travis-ci.org/target/lorri/builds/605036891 passed.
> +  doCheck = false;

Yep, you can do something like

```
preCheck = ''
  export NIX_PATH=nixpkgs=${src}/nix/bogus-nixpkgs
''
