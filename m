From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: race conditions from simultaneous autologin of nixos user in the install ISO
Date: Fri, 11 Oct 2019 10:46:42 +0000
Message-ID: <70945.c541014721@nixpkgs.nixlore.dev>
In-Reply-To: <70945@nixpkgs.nixlore.dev>
References: <70945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70945#issuecomment-541014721
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report @CMB.

## Analysis

I can see the race condition in my [/etc/profile](https://gist.github.com/zimbatm/991883c07704f9c5f47c83a581812b3b). For example here:
```sh
  if ! [ -L "$HOME/.nix-profile" ]; then
      if [ "$USER" != root ]; then
          ln -s "$NIX_USER_PROFILE_DIR/profile" "$HOME/.nix-profile"
      else
          # Root installs in the system-wide profile by default.
          ln -s /nix/var/nix/profiles/default "$HOME/.nix-profile"
      fi
  fi
```
it's possible for two concurrent login shells to not have `$HOME/.nix-profile`, and then rate to create the symlink.

Same here:
```sh
  # Set up a default Nix expression from which to install stuff.
  if [ ! -e "$HOME/.nix-defexpr" -o -L "$HOME/.nix-defexpr" ]; then
      rm -f "$HOME/.nix-defexpr"
      mkdir -p "$HOME/.nix-defexpr"
      if [ "$USER" != root ]; then
          ln -s /nix/var/nix/profiles/per-user/root/channels "$HOME/.nix-defexpr/channels_root"
      fi
  fi
```

The source of this file seems to be coming from nix itself: https://github.com/NixOS/nix/blob/7d5716aeb9509615eb344d9d305902bfa8ee22f2/scripts/nix-profile.sh.in#L18-L52

And has been removed entirely in master as part of https://github.com/NixOS/nix/pull/3136

## Conclusion

Luckily the race-conditions only seem to cause error outputs but still produce correct results in both cases. I believe that this will be fixed automatically on the next nix 2.3 release.

/cc @grahamc
