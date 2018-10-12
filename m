From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use avr-gcc
Date: Fri, 12 Oct 2018 05:52:09 +0000
Message-ID: <48205.c429212091@nixpkgs.nixlore.dev>
In-Reply-To: <48205@nixpkgs.nixlore.dev>
References: <48205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48205#issuecomment-429212091
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this does enough, but you could try adding something like,

```nix
avrgcc-wrapper = pkgs.stdenv.mkDerivation rec {
      name = "avrgcc-wrapper-${version}";
      version = pkgs.stdenv.lib.strings.getVersion pkgs.avrgcc.name;
      nativeBuildInputs = [ pkgs.makeWrapper ];
      builder = pkgs.writeText "builder.sh" ''
        source $stdenv/setup
        mkdir -p $out/bin $out/lib
        for exe in gcc g++; do
          makeWrapper "${pkgs.avrgcc}/bin/avr-$exe" "$out/bin/avr-$exe" --add-flags "-B${pkgs.avrlibc}/avr/lib -isystem ${pkgs.avrlibc}/avr/include"
        done
        ln -s ${pkgs.avrgcc}/lib/* $out/lib/
      '';
    };
```

to your `config.nix`. If I do that, I can compile your test program but I haven't tried running it.

If this does work, we should add it to `nixpkgs` as I agree with your assessment that the status quo seems incomplete.
