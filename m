From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bundlerEnv: add wrapper
Date: Sun, 10 Jan 2016 04:37:36 +0000
Message-ID: <12284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12284
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a `.wrapper` attribute to the `bundlerEnv` derivation. Its main purpose is to enable easy packaging of simple Ruby scripts with Gemfiles. For example:

```
let env = bundlerEnv {
  name = "my-script-env";

  inherit ruby;
  gemfile = ./Gemfile;
  lockfile = ./Gemfile.lock;
  gemset = ./gemset.nix;
};

in stdenv.mkDerivation {
  name = "my-script";

  buildInputs = [ env.wrapper ];

  script = ./my-script.rb;

  buildCommand = ''
    mkdir -p $out/bin
    install -D -m755 $script $out/bin/my-script
    patchShebangs $out/bin/my-script
  '';
}
```

cc @cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12284
base-commit: 36fc03edb6ad8f9c5b29bfba43d11d8526e4f682
