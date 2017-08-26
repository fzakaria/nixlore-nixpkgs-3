From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document that systemd.services.<name>.script is the same as systemd.services.<name>.serviceConfig.ExecStart
Date: Sat, 26 Aug 2017 08:26:10 +0000
Message-ID: <28539.c325102243@nixpkgs.nixlore.dev>
In-Reply-To: <28539@nixpkgs.nixlore.dev>
References: <28539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28539#issuecomment-325102243
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vyp: "ExecStart" must be the absolute path to a program, plus arguments (see https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=). "script" are shell commands that NixOS places in a shell script and then passes the abosolute path to that script to "ExecStart".

In nixpkgs/nixos/modules/system/boot/systemd.nix you'll find this code:

```
          { serviceConfig.ExecStart = makeJobScript "${name}-start" ''
              #! ${pkgs.stdenv.shell} -e
              ${config.script}
            '' + " " + config.scriptArgs;
          })
```

if that makes it clearer.
