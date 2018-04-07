From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bepasty: make it a package again
Date: Sat, 07 Apr 2018 21:46:01 +0000
Message-ID: <38300.c379501465@nixpkgs.nixlore.dev>
In-Reply-To: <38300@nixpkgs.nixlore.dev>
References: <38300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38300#issuecomment-379501465
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure what the best option is in this case. /cc @FRidh 

The relevant lines from the systemd service:
```nix
        systemd.services."bepasty-server-${name}-gunicorn" = {
          environment = let
            penv = python.buildEnv.override {
              extraLibs = [ bepasty gevent ];
            };
          in {
            BEPASTY_CONFIG = "${server.workDir}/bepasty-${name}.conf";
            PYTHONPATH= "${penv}/${python.sitePackages}/";
          };
          ExecStart = ''${gunicorn}/bin/gunicorn bepasty.wsgi --name ${name} ..."
        };
```
