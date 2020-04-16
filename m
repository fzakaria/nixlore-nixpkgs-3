From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ping6: raw socket: Operation not permitted
Date: Thu, 16 Apr 2020 13:11:26 +0000
Message-ID: <85345.c614643362@nixpkgs.nixlore.dev>
In-Reply-To: <85345@nixpkgs.nixlore.dev>
References: <85345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85345#issuecomment-614643362
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@est31 do you need the ping binary from `inetutils`? If not you could use `ping -6 google.com` (from `iputils`, which we install with the necessary capabilities by default - see `nixos/modules/security/wrappers/default.nix`).

For `inetutils` we'd have to e.g. add a module (`programs.inetutils.enable`) that provides such a wrapper. But since that usage is rare it might be better to just add it to one's local configuration.

@matthewbauer this reminds me that I was wondering if we should maybe stop shipping the binaries `ping` and `ping6` form `inetutils` by default (e.g. something like `withPing ? false`). The problem is that if a user installs `inetutils` only `ping6` will be from `inetutils` while `ping` will still be from `iputils` due to the wrapper (earlier in `$PATH`). What do you think?

Additionally I just noticed that `man ping` shows the manual page from `inetutils`. I guess we should at least reduce the meta priority to avoid this incorrect conflict resolution (differing binary and man page).
