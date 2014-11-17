From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: add version with no private key access rights check
Date: Mon, 17 Nov 2014 16:50:06 +0000
Message-ID: <5015.c63335089@nixpkgs.nixlore.dev>
In-Reply-To: <5015@nixpkgs.nixlore.dev>
References: <5015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5015#issuecomment-63335089
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't have to copy the keys for each nixbld\* user. Here is my config:

```
let
  nixSshConfigFile = pkgs.writeText "ssh_config" ''
    # ssh config file that allows the nix-daemon to use SSH keys to access git
    # repos over SSH. The private key (IdentifyFIle) must be readable by the
    # nixbld{1..10} users or the 'nixbld' group. No ordinary user should be
    # member of the 'nixbld' group.
    Host *
      IdentityFile /root/nix-daemon-ssh/id_rsa
      StrictHostKeyChecking no
  '';
in
  [...]

  environment.sessionVaraible.NIX_PATH = lib.mkForce
    [ # Default entries
      "/nix/var/nix/profiles/per-user/root/channels/nixos"
      "nixpkgs=/etc/nixos/nixpkgs"
      "nixos-config=/etc/nixos/configuration.nix"
      # For fetchgitPrivate
      "ssh-config-file=${nixSshConfigFile}"
    ];
```

I've made `id_rsa` and `id_rsa_pub` are readable by the `nixbld` group.

Maybe we this could be wrapped up, so that all input that is needed is the path to the key?

Also have a look at https://github.com/NixOS/nixpkgs/issues/4004.
