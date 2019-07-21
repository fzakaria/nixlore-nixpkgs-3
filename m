From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide more assistance for users to find SSL certificates (the "unable to get local issuer certificate" problem)
Date: Sun, 21 Jul 2019 23:18:10 +0000
Message-ID: <3382.c513596055@nixpkgs.nixlore.dev>
In-Reply-To: <3382@nixpkgs.nixlore.dev>
References: <3382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-513596055
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this problem today in a nix-shell FHS environment where my build git clones over https. The solution was similar to [this comment](https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-197314856); added cacert to `targetPkgs` and defined `GIT_SSL_CAINFO` in the `fhs.nix`:

```nix
# ...
{
  name = "fhs";
  targetPkgs = pkgs: with pkgs; [
    # ...
    cacert
    # ...
  ];

  # ...
  profile = ''
    PS1="\n$PS1\n\$ "
    export GIT_SSL_CAINFO=~/.nix-profile/etc/ssl/certs/ca-bundle.crt
  '';
  # ...
}
```
