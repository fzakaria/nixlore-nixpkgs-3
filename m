From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim_configurable: support managing plugins in "vim packages"
Date: Sun, 19 Feb 2017 21:27:09 +0000
Message-ID: <22776.c280950573@nixpkgs.nixlore.dev>
In-Reply-To: <22776@nixpkgs.nixlore.dev>
References: <22776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22776#issuecomment-280950573
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've change my patch to use the more explicit approach, and to use `packages` instead of `packPath`, like so:

```
vimrcConfig.packages {
  myVimPackage = with vimPlugins; {
    start = [ youcompleteme ];
    opt = [ elm-vim ];
  };
};
```
