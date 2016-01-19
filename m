From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make /var/lib/postfix world-readable
Date: Tue, 19 Jan 2016 12:38:53 +0000
Message-ID: <12459.c172839299@nixpkgs.nixlore.dev>
In-Reply-To: <12459@nixpkgs.nixlore.dev>
References: <12459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12459#issuecomment-172839299
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Jan 19, 2016 at 04:26:00AM -0800, Nikolay Amiantov wrote:

> Pay attention to `postfix-script` in `/libexec` -- it checks
> most permissions and reports errors. It took me quite some 
> time to make it run warning-free. `0750` and `root:postdrop`
> would be nice -- it's strange it worked for me with
> `sudo -u nobody sendmail`, but `0700` sounds incorrect indeed .

```
[avn@bulldozer:pts/1]~/nixos/nixpkgs% sudo /nix/store/vkqzf05x54fdic6wmwlx1hsc3f8ahiv1-postfix-3.0.3/libexec/postfix/postfix-script check                                     ~/nixos/nixpkgs
This script must be run by the postfix command.
Do not run directly.
[avn@bulldozer:pts/1]~/nixos/nixpkgs% sudo postfix check                                                                                                                      ~/nixos/nixpkgs
[avn@bulldozer:pts/1]~/nixos/nixpkgs%
```

```
[avn@bulldozer:pts/1]~/nixos/nixpkgs% sudo postfix set-permissions                                                                                                             ~/nixos/nixpkgs
chown: changing ownership of '/nix/store/vkqzf05x54fdic6wmwlx1hsc3f8ahiv1-postfix-3.0.3/libexec/postfix': Read-only file syste
```

It have own `set-permissions` command, but is broken on nixos.
May be will be good idea to kick all unneeded stuff from code
which do `set-permissions`, and call it on activation.
