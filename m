From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to add modules to Nginx?
Date: Thu, 12 Apr 2018 20:08:35 +0000
Message-ID: <38868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38868
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't found any obvious way for do this. :confused: 
```Nix
final: previous: {
        nginxMainline = (previous.nginxMainline.override {
                #modules = [ "brotli" ]; # doesn't work
                #modules = [ nginxModules.brotli ]; # doesn't work too
                #modules = [ modules.brotli ]; # doesn't work too
                #modules = [ brotli ]; # doesn't work too
        }).overrideAttrs(oldAttrs: with previous; rec {
                name = "nginx";
                version = "1.13.11";

                src = fetchurl {
                        url = "http://nginx.org/download/nginx-${version}.tar.gz";
                        sha256 = "01bgld6pv9sms9bsmx863yqw2hnivxhn91xs6imqklj48sbrqy9m";
                };
        });
}
```
...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38868
