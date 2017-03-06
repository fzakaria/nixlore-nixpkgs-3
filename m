From: "cruegge" <cruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Mon, 06 Mar 2017 10:26:49 +0000
Message-ID: <18315.c284358363@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-284358363
X-GitHub-Login: cruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple way to get the automatic updating might be to install a script that artificially depends on everything you want and calls `nix-shell` on itself, something like

    runCommand "fooenv"
    { buildInputs = [ <...> ]; }
    ''
      mkdir -p $out/bin
      cat > $out/bin/fooenv <<EOF
      #! ${stdenv.shell}
      exec nix-shell \$(nix-store --query --deriver $out)
      # $buildInputs $nativeBuildInputs
      EOF
      chmod +x $out/bin/fooenv
    '';
