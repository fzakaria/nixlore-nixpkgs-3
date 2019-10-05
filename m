From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install systemctl service on nixos
Date: Sat, 05 Oct 2019 14:13:36 +0000
Message-ID: <70437.c538653301@nixpkgs.nixlore.dev>
In-Reply-To: <70437@nixpkgs.nixlore.dev>
References: <70437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70437#issuecomment-538653301
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like the stackoverflow answer was  pretty spot on. You take some derivation of your package, add it to [`systemd.packages`](https://nixos.org/nixos/options.html#systemd.packages), then when you do `nixos-rebuild`, it should give you a new systemd configuration which includes your package.

```
trace: Systemd Service field `Restart' cannot have value `Always'.
```
I think you want `always`, lower-case
It's failing validation from this assertion https://github.com/NixOS/nixpkgs/blob/1a27482a6ce3e14dab274ef55051111b25a33cff/nixos/modules/system/boot/systemd-unit-options.nix#L12
