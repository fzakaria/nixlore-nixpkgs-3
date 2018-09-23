From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attribute 'buildPythonApplication' missing in multibootusb
Date: Sun, 23 Sep 2018 10:08:52 +0000
Message-ID: <46798.c423805375@nixpkgs.nixlore.dev>
In-Reply-To: <46798@nixpkgs.nixlore.dev>
References: <46798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46798#issuecomment-423805375
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem: it was due to the following lines in my `config.nix`:

```nix
{
  packageOverrides = pkgs: with pkgs; {
    python36Packages.matplotlib = python36Packages.matplotlib.override { enableTk = true; }; # this causes the bug
    python3Env = python3.withPackages (ps: with ps; [ matplotlib ] );
  };
}
```

The package override was meant to enable the Tk backend in `matplotlib`, but somehow it screws things up.
