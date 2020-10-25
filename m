From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Sun, 25 Oct 2020 21:28:15 +0000
Message-ID: <54425.c716214713@nixpkgs.nixlore.dev>
In-Reply-To: <54425@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#issuecomment-716214713
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to run sourcehut with these packages and systemd services until the module in #65109 is merged?
This is what I am trying, but the service doesn't find the dependencies:

```nix
  systemd.services.sourcehut-meta = {
      description = "meta.sr.ht website service";
      requires = ["postgresql.service"];
      after = [ "postgresql.service network.target" ];

      environment = let
        penv = pkgs.python.buildEnv.override {
          extraLibs = [ pkgs.sourcehut.metasrht ] ;
        };
      in
      {
              PYTHONPATH = "${penv}/${pkgs.python.sitePackages}";
      };

      serviceConfig = {
        Type = "simple";
        User = "sourcehut";
        Restart = "always";
        ExecStart = ''${pkgs.python38Packages.gunicorn}/bin/gunicorn app.py --chdir ${pkgs.sourcehut.metasrht}/lib/python3.8/site-packages/metasrht -b 127.0.0.1:5000'';
      };
   };
```

`journalctl -u sourcehut-meta.service` shows: ` ModuleNotFoundError: No module named 'metasrht'`
