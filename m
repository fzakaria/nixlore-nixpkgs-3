From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 0.77.3 -> 0.80.3
Date: Fri, 19 Oct 2018 04:51:08 +0000
Message-ID: <48630.c431244205@nixpkgs.nixlore.dev>
In-Reply-To: <48630@nixpkgs.nixlore.dev>
References: <48630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48630#issuecomment-431244205
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda  - actually, I tested the .2 version and didn't realize this was PR was changed to .3

The override of ```voluptuous-serialize``` doesn't work as it uses ```fetchFromGitHub``` and not ```fetchPyPi``` so you cannot call ```src.override```:

```
while evaluating the attribute 'src.name' at /home/peter/src/active/nixpkgs_unstable/pkgs/servers/home-assistant/default.nix:57:9:
while evaluating the attribute 'src.override' at /home/peter/src/active/nixpkgs_unstable/pkgs/development/python-modules/voluptuous-serialize/default.nix:10:3:
attribute 'override' missing, at /home/peter/src/active/nixpkgs_unstable/pkgs/servers/home-assistant/default.nix:57:15
```

There are no other users of ```voluptuous-serialize``` so we can probably get away with just updating that straight to 2.0.0 and dropping the override.
