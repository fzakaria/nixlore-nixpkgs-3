From: "spaceCamel" <spaceCamel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't add new plugins to Kibana
Date: Fri, 08 Jul 2016 11:14:31 +0000
Message-ID: <16795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16795
X-GitHub-Login: spaceCamel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to install "elastic/sense" plugin in kibana, but I can't find a way to do it.

Looking into `kibana.nix` I noticed there is a static `bundled_plugin_ids` list. I'm not sure if "elastic/sense" should be added there and how. 

I tried to use kibana command line to install the plugin as shown below, but that failed too because the plugin directory is read-only.
### Steps to reproduce

Add following services to `/etc/nixos/configuration.nix` and switch:

```
services {
    elasticsearch = {
        enable = true;
        dataDir = "/home/elasticsearch";
    };
    kibana {
        enable = true;
        dataDir = "/home/kibana";
    };
}
```

Run from CLI:

```
# sudo -u kibana BABEL_CACHE_PATH=/home/kibana/.babelcache.json kibana plugin -i elastic/sense
Installing sense
Plugin installation was unsuccessful due to error "EROFS: read-only file system, mkdir '/nix/store/b7fd6i35ym8axl0v7ip9sfhai9grn8ki-kibana-4.4.1/libexec/kibana/installedPlugins/.plugin.installing'"
```

Note, I configured `services.kibana.dataDir = "/home/kibana"` so I had to pass `BABEL_CACHE_PATH` on the CLI otherwise Kibana would try and fail writing the ".babelcache.json" file in "/nix/store/..."
## Technical details
- System: `16.03.1028.0546a4a (Emu)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.03.1028.0546a4a`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16795
