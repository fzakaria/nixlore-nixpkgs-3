From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `~/.profile` never gets called
Date: Tue, 02 Dec 2014 03:49:03 +0000
Message-ID: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where should I perform my user profile environment setup then? Searched options, but there seemed to be no options for user specific environment setup.

Attempted something funky like:
``` .bash
  environment.extraInit = 
    ''
    if [-e $HOME/.profile] then;
        . $HOME/.profile
    fi  
    '';
```
in `configuration.nix`. It simply crashed my `sudo` command and did not source `~/.profiles`.
As a result, reverted to the previous generation.

Feels like it would be much simpler to have `.profile` called as in many other linux distros.

I want user installed packages to be based on my `nixpkgs` git repository while keeping 14.04's stability for the system. However, `import <nixpkgs>` directive uses the root user's channel
instead of the `nixpkgs` repository tucked in `.nix-defexpr/nixpkgs/` while `nix-env` do use my repository.  Setting `NIX_PATH` however seemed to be recognized perfectly by the `import`
command. Hence the need get a permanent alteration of user profile's environment.

I actually do not plan in the short term to upgrade my system to something unstable. Any
possible workaround?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5200
