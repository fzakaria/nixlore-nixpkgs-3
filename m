From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnu-crypt.h missing, causes `pip install bcrypt==1.0.2` to fail
Date: Sun, 04 Nov 2018 03:25:57 +0000
Message-ID: <49724.c435638946@nixpkgs.nixlore.dev>
In-Reply-To: <49724@nixpkgs.nixlore.dev>
References: <49724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49724#issuecomment-435638946
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For ease of repro, here's a container that can be used to reproduce this:

```
  containers.repro = {
    config = {config, pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        gcc
        libffi libxml2 libxslt libyaml openssl openldap cyrus_sasl zlib
        (python27Full.withPackages (ps: with ps; [ pip setuptools cffi bcrypt ]))
      ];

      users = {
        extraUsers."reprouser" = {
          isNormalUser = true;
          uid = 1000;
        };
        mutableUsers = true;
      };
    };

    autoStart = true;
    privateNetwork = false;
    hostAddress = "192.168.100.1";
    localAddress = "192.168.100.2";
  };
```

I'm trying to set up a local `realms-wiki` instance in this container; running a root-login to `repro` and `pip install bcrypt==1.0.2` or `pip install realms-wiki` should work.
