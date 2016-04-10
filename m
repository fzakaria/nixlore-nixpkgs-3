From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Shout: configure with attrs
Date: Sun, 10 Apr 2016 14:39:22 +0000
Message-ID: <14564.c207994877@nixpkgs.nixlore.dev>
In-Reply-To: <14564@nixpkgs.nixlore.dev>
References: <14564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14564#issuecomment-207994877
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ach, sorry, I just realized that this will now break existing configs that set `configFile = null` in order to get a generated config ... The backward compatible way would be to leave the `configFile` option as `types.nullOr types.lines` and instead tweak the logic in the implementation. So you'd have

``` nix
preStart = ''
  ln -sf ${pkgs.writeText "config.js" (if (cfg.configFile == null) then configFile else cfg.configFile)} ${shoutHome}/config.js
'';
```

in the implementation (only evaluated on wetware so probably buggy, but you get the idea).
