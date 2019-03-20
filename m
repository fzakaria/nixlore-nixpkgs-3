From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install elasticsearch plugins
Date: Wed, 20 Mar 2019 22:14:44 +0000
Message-ID: <56777.c475049469@nixpkgs.nixlore.dev>
In-Reply-To: <56777@nixpkgs.nixlore.dev>
References: <56777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56777#issuecomment-475049469
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changing the [module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/search/elasticsearch.nix#L33) to
```nix
  esPlugins = pkgs.stdenv.mkDerivation {
    name = "elasticsearch-plugins";
    buildCommand = ''
      mkdir -p $out/plugins
      for plugin in  ${concatStringsSep " " cfg.plugins}; do
        cp -r $plugin/plugins/* $out/plugins
      done
    '';
  };
```
seems to work, which lets me believe that the aforementioned [link](https://www.elastic.co/guide/en/elasticsearch/reference/2.1/breaking_20_plugin_and_packaging_changes.html#_symbolic_links_and_paths) is relevant here.

> A configured path may itself be a symbolic link, but no symlinks under that path will be followed.
