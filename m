From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_weechat-matrix-bridge:_fails_to_load_with_=E2=80=9Cundefine?= =?utf-8?q?d_symbol:_lua=5Fobjlen=E2=80=9D?=
Date: Wed, 24 Jul 2019 19:26:31 +0000
Message-ID: <65271.c514767038@nixpkgs.nixlore.dev>
In-Reply-To: <65271@nixpkgs.nixlore.dev>
References: <65271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65271#issuecomment-514767038
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WeeChat can be built with Python using an expression like this:

``` nix
weechat.override {
  configure = { availablePlugins }: {
    plugins = with availablePlugins; [
      python
    ];
  };
}
```

It would be awesome to get some feedback on how reliable this works, then we could actually deprecate this package :)
