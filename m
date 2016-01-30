From: "chairmank" <chairmank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Sat, 30 Jan 2016 18:35:24 +0000
Message-ID: <5200.c177268706@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-177268706
X-GitHub-Login: chairmank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue relates to (at least) two overlapping questions:
1. In which scenarios (interactive shell, login via display manager, etc.) do we expect `~/.profile` be sourced?
2. Do we expect the per-user `~/.profile` to be automatically sourced after the system-wide `/etc/profile`?

I am agnostic about question (1). I observe that `/etc/profile` is read when I login. I don't care why or how this happens.

However, I am interested in question (2). Why is `~/.profile` ignored even though `/etc/profile` is read? My naive expectation is that `/etc/profile` ought to automatically source `~/.profile`.

To get this behavior, I updated my nix configuration to populate a `/etc/profile.local` file:

```
environment.etc."profile.local".text = 
  ''
  # /etc/profile.local: DO NOT EDIT - this file has been generated automatically.

  if test -f "$HOME/.profile"; then
    . "$HOME/.profile"
  fi
  '';
```

`/etc/profile` reads `/etc/profile.local`, if it exists (https://github.com/NixOS/nixpkgs/blob/3f417e627221f33d0f1807a01ae6749c71f7391f/nixos/modules/programs/bash/bash.nix#L164).

This is a kludgy workaround, but it's not as bad as sourcing `~/.profile` in `~/.bashrc` or another place, which is simply backwards.

I don't have an opinion about whether this ought to be the default behavior. If people want it, then I'll gladly make a pull request.
