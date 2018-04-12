From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add modules to Nginx?
Date: Thu, 12 Apr 2018 20:56:23 +0000
Message-ID: <38868.c380941790@nixpkgs.nixlore.dev>
In-Reply-To: <38868@nixpkgs.nixlore.dev>
References: <38868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38868#issuecomment-380941790
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That must be something else then, I have confirmed the following overlay works locally:

```nix
final: previous: {
  nginxMainline = (previous.nginxMainline.override {
    modules = with previous.nginxModules; [ brotli ];
  }).overrideAttrs(oldAttrs: rec {
    name = "nginx";
    version = "1.13.11";

    src = previous.fetchurl {
      url = "http://nginx.org/download/nginx-${version}.tar.gz";
      sha256 = "01bgld6pv9sms9bsmx863yqw2hnivxhn91xs6imqklj48sbrqy9m";
    };
  });
}
```

You could pass `--show-trace -vvv` to get more information (but don't paste it here directly, use a gist)
