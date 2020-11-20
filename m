From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage vs buildPythonApplication
Date: Fri, 20 Nov 2020 17:44:29 +0000
Message-ID: <45503.c731308707@nixpkgs.nixlore.dev>
In-Reply-To: <45503@nixpkgs.nixlore.dev>
References: <45503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45503#issuecomment-731308707
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A user may want to run a WSGI app through gunicorn. In this case, it makes sense to include the application into a `buildEnv`:

```nix
  issoEnv = pkgs.python3.buildEnv.override {
      extraLibs = [
        pkgs.isso
        pkgs.python3Packages.gunicorn
        pkgs.python3Packages.gevent
      ];
  };
```

Then, we could invoke `${issoEnv}/bin/gunicorn isso.run` to run Isso through Gunicorn. Is there a better way for that? If not, would it makes sense to makes Isso a module instead of an application (and I suppose this could impact other WSGI applications).
