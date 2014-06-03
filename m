From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: myEnvFun for IPython with Nix on openSuse host
Date: Tue, 03 Jun 2014 17:59:05 +0000
Message-ID: <2818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2818
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I wrote to the mailing list before and was referred to here, as this issue seems to be a bug in nixpkgs. The full story can be found under [this link](http://article.gmane.org/gmane.linux.distributions.nixos/13175). I'll repeat the problem itself here.

I wrote an environment function for development with ipython using `myEnvFunc`:

```
ipython = pkgs.myEnvFun {
  name = "ipython";
  buildInputs = with pkgs; let p27=python27Packages; in [
    stdenv python
    p27.readline
    p27.ipython
    p27.numpy
  ];
};
```

Installation with `nix-env -i env-ipython` works fine, but when I try to load it I get a long list of error messages:

```
$ load-env-ipython
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
# repeated 61 times
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
/nix/store/1j8nx7r6a7s76hj14b7lgqij7yddmvw2-gdk-pixbuf-2.30.6/nix-support/setup-hook: line 11: /lib/gdk-pixbuf-loaders-2.0//loaders.cache: No such file or directory
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
# repeated 17 times
mkdir: cannot create directory ‘/lib/gdk-pixbuf-loaders-2.0/’: Permission denied
env-ipython loaded
```

The IPython shell seems works to be working under this environment, and I can also import the numpy module. However, something must be wrong.

I'm running Nix in single user mode on an openSuse 13.1 host. I installed it using the install script.

Best,

Andreas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2818
