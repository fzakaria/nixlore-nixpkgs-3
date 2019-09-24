From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.emacs: fx: do not set EDITOR = [ ]
Date: Tue, 24 Sep 2019 21:03:55 +0000
Message-ID: <69318.c534747358@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318#issuecomment-534747358
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/da9e40fcc299adbaeb0f2b0198dafaaf70e54b0d/nixos/modules/services/editors/emacs.nix#L74-L82

And the resulting right behavior in the setup is:
```nix
let

  cfg = config.services.emacs;

in {

  config = {

    } // (if cfg.defaultEditor then {
      ## Touch EDITOR var only if `emacs.defaultEditor`
      environment.variables.EDITOR = mkOverride 900 "${editorScript}/bin/emacseditor";
    } else {});

}
```
