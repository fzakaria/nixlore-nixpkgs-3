From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
Date: Tue, 10 Jul 2018 00:00:25 +0000
Message-ID: <40165.c403656407@nixpkgs.nixlore.dev>
In-Reply-To: <40165@nixpkgs.nixlore.dev>
References: <40165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40165#issuecomment-403656407
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon I should probably have been clearer, I was referring to dezgeg's report that you get a warning printed even in contexts where the variable is expanded, e.g.:

```
warning: Nix search path entry '/home/cumber/.nix-defexpr/channels' does not exist, ignoring
```

The behaviour I'm seeing is that nix commands run as my own user (`nix run`, `nix-env`, etc) print a warning with my home folder spelled out in full, but running `sudo nixos-rebuild` prints a warning with the text `$HOME` in the path.

The cause of the former seems to be an "improper" state for no subscribed channels (nonexistent `channels` symlink instead of a symlink to a folder with a blank manifest), and I found *that* can be resolved by the step I mentioned. I still get the `$HOME` warnings on `nixos-rebuild`, but not warnings on every nix command now.
