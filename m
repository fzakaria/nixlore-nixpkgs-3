From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Handle submodules for type "either"
Date: Sun, 20 Mar 2016 12:00:45 +0000
Message-ID: <14053.c198911633@nixpkgs.nixlore.dev>
In-Reply-To: <14053@nixpkgs.nixlore.dev>
References: <14053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14053#issuecomment-198911633
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig I wonder, would it make more sense to do it as an option set attribute which is interpreted to forward simple value (no attribute set) as the value of an option which is located below, such as:

```
options = {
  _defaultOption = "display";
  display = mkOption { … };
  primary = mkOption { … };
  extraConfig = mkOption { … };
};
```

What do you think?

This way we would have a similar feature without the burden of creating submodules, when we just want a shortcut notation.

One case where this would make total sense, would be for url, where we might want to decompose them into multiple options:

```
let
  parseUrl = url: {
    protocol = …;
    domain = …;
    port = …;
    path = …;
  };

in

{
  options.services.foobar = {
    listen = {
      _default = "url";
      protocol = mkOption { … };
      domain = mkOption { … };
      port = mkOption { … };
      path = mkOption { … };
      url = mkOption { … };
    };
  };
  config = {
    listen = mkDefault (parseUrl config.url);
    firewall.openTcpPort.port = config.listen.port;
  };
}
```
