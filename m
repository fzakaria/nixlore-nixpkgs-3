From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install elasticsearch plugins
Date: Wed, 20 Mar 2019 21:11:17 +0000
Message-ID: <56777.c475029983@nixpkgs.nixlore.dev>
In-Reply-To: <56777@nixpkgs.nixlore.dev>
References: <56777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56777#issuecomment-475029983
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have been playing around with this a little.

What i have found so far:
it can made to work by symlinking `elasticsearch-oss` when building the package.

this has to be done here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/search/elasticsearch/plugins.nix#L9

resulting in:
```nix
    installPhase ? ''
      mkdir -p $out/config
      mkdir -p $out/plugins
      ln -s ${elasticsearch-oss}/lib $out/lib
      ES_HOME=$out ${elasticsearch-oss}/bin/elasticsearch-plugin install --batch -v file://$src
      rm $out/lib
    ''
```

BUT:
the elasticsearch-service-modules symlinks the plugins into `${cfg.dataDir}/plugins` [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/search/elasticsearch.nix#L171)

this results in elasticsearch trying to load the plugins but failing with `access denied ("java.io.FilePermission"` just as mentioned [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/search/elasticsearch.nix#L179) in the case of symlinking the elasticsearch-config.

this can be worked around by copying the plugins instead of symlinking [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/search/elasticsearch.nix#L171).
 resulting in:
```nix
        mkdir -p ${cfg.dataDir}/plugins
        for plugin in  ${concatStringsSep " " cfg.plugins}; do
          cp -r $plugin/plugins/* ${cfg.dataDir}/plugins
        done
```

but this kind of seems crappy.

the root cause might be this: 
https://www.elastic.co/guide/en/elasticsearch/reference/2.1/breaking_20_plugin_and_packaging_changes.html#_symbolic_links_and_paths
