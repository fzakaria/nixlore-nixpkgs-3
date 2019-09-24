From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.emacs: fx: do not set EDITOR = [ ]
Date: Tue, 24 Sep 2019 21:03:41 +0000
Message-ID: <69318.c534747262@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318#issuecomment-534747262
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace 

Man, 

The manual and the example you link to are restating that I wrote prior.

In example the thin is in that - the possibility of declaration of `config.services.httpd.enable` means `httpd` should being installed by Nix (`httpd.enable` depends on `httpd` being installed). And the `optional` - modifies the list of packages for installation `environment.systemPackages = [ ... ];`, that creates a loop that I told you about.

In the thing I fix:
https://github.com/NixOS/nixpkgs/blob/da9e40fcc299adbaeb0f2b0198dafaaf70e54b0d/nixos/modules/services/editors/emacs.nix#L5-L8
https://github.com/NixOS/nixpkgs/blob/da9e40fcc299adbaeb0f2b0198dafaaf70e54b0d/nixos/modules/services/editors/emacs.nix#L37
https://github.com/NixOS/nixpkgs/blob/da9e40fcc299adbaeb0f2b0198dafaaf70e54b0d/nixos/modules/services/editors/emacs.nix#L74-L82

```nix
  } // (if cfg.defaultEditor then {
    ## Touch EDITOR var only if `cfg.defaultEditor`
    environment.variables.EDITOR = mkOverride 900 "${editorScript}/bin/emacseditor";
  } else {});
```

You just did not seen that `cfg` is a local override here. I myself would not have such code style, name one things alike other things - it leads to confusion during reading of the code. Your argument did not accounted for this overload.

The `cfg.defaultEditor` is in fact `config.services.emacs.defaultEditor`, and as such it is completely independent thing from the `environment.variables.EDITOR`. So there was nothing to fix by `mkIf` in the first place.

My prior descriptions still hold true, and as so - return to `if` this is still the right fix.

Please stop - this is a minor, obvious fix. I do not have so much time in life, as also do you, to deal with one `if` statement.
