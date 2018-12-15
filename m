From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nonsensical infinite loop when tracing runCommand result
Date: Sat, 15 Dec 2018 06:10:42 +0000
Message-ID: <52170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52170
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I just spent over 3 hours tracing down / minimising an infinite loop that just made nix hang.

### Steps to reproduce

Create and deploy a `nixops` deployment with contents:

```nix
{
  machine1 = { pkgs, ... }: {

    systemd.services.bla = {
      preStart = builtins.trace (pkgs.runCommand "a" {} "b") "c";
    };

  };
}
```

`nixops deploy`ing this will hang forever.

Moving the `trace` further out the following way succeeds and traces something:

```nix
{
  machine1 = { pkgs, ... }: {

    systemd.services.bla = builtins.trace (pkgs.runCommand "a" {} "b") {
      preStart = "c";
    };

  };
}
```

Moving it even further out the following way produces `error: infinite recursion encountered`

```nix
{
  machine1 = { pkgs, ... }: builtins.trace (pkgs.runCommand "a" {} "b") {

    systemd.services.bla = {
      preStart = "c";
    };

  };
}
```

What the hell is going on?

How can we avoid it to save people debugging time when they accidentally write this?

I'd also be thankful for reproductions by other people, and in particular whether this works with normal `configuration.nix` and without nixops.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52170
