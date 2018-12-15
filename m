From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nonsensical infinite loop when tracing runCommand result
Date: Sat, 15 Dec 2018 06:29:37 +0000
Message-ID: <52170.c447541957@nixpkgs.nixlore.dev>
In-Reply-To: <52170@nixpkgs.nixlore.dev>
References: <52170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52170#issuecomment-447541957
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, this does not hang:

```nix
{
  machine1 = { pkgs, ... }: {

    systemd.services.bla = {
      unitConfig.ExecStart = builtins.trace (pkgs.runCommand "a" {} "b") "c";
    };

  };
}
```

What is special about `preStart` (or `script`, which also hangs) that makes it hang for that?

It suggests that `pkgs` itself, or `pkgs.runCommand`, somehow depends on the `preStart` value, but I don't get why that would be (or why it would make sense to be this way).
