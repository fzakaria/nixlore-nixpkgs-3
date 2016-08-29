From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Mon, 29 Aug 2016 20:04:55 +0000
Message-ID: <17933.c243238849@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-243238849
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does script work in NixOS? Does this actually get wired up to ExecStart? What's the advantage of doing it how you have it rather than having a series of ExecStart lines?

In a nutshell, [`script`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L238) contents are inserted in a script that is called by the unit `ExecStart`.

There are two advantages in using `script`:
- NixOS modules attributes names have to be unique, so to generate a list of `ExecStart` commands it is needed to pass the commands as a list, for example `ExecStart = [ "${pkgs.iproute}/bin/ip ..." "${pkgs.wireguard}/bin/wg ..." ... ];`.
  Note that it is possible to turn the multiline string into a string list programmatically with something like `builtins.filter (x: x != "") (lib.splitString "\n" multilinestring)`, but this is rather ugly.
- Commands in `ExecStart` have to be absolute.
  `script` on the other side can take advantage of the unit `path`, so users can use `ip ...` instead of `${pkgs.iproute}/bin/ip ...` in `pre/postSetup`. Note that the unit path contains only `iproute` and `wireguard`, so other commands such as `resolvconf` must be prepended with `${pkgs.foo}/bin/`. (a nice thing with `${pkgs.foo}/bin/foo` notation is that the package doesn't need to be installed on the system, nix automatically manage it)

So using `script` make the module a little more user friendly while improving its readability/maintainability.

The added [`preStop`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L256) is `script` for `ExecStop`, its contents are inserted in a script that is called by the unit `ExecStop`.

Changes are in a new commit to facilitate review, most important ones are:
- added `ExecStop` (via `preStop`).
- added a silly example for `preSetup` that you might want to change.
- added `postShutdown` to fit more use cases like the `resolconf` example.
- added `meta.maintainers`.
