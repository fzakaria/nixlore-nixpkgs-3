From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weechat crashes on launch under Ubuntu
Date: Tue, 02 Jul 2019 19:51:03 +0000
Message-ID: <64167.c507820579@nixpkgs.nixlore.dev>
In-Reply-To: <64167@nixpkgs.nixlore.dev>
References: <64167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64167#issuecomment-507820579
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cutting Python out of the equation allowed Weechat to run. I added this to my config.nix:

```
myWeechat = pkgs.weechat.override {
  configure = { availablePlugins, ... }: {
    plugins = with availablePlugins; [ lua ];
  };
};
```

Then, running

1. `nix-env -iA nixpkgs.myWeechat`
2. `weechat`

worked fine.
