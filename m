From: "jbmusso" <jbmusso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arion package build failure on Mac Os X ("OSError: AF_UNIX path too long" error when building docker)
Date: Mon, 28 Oct 2019 20:18:58 +0000
Message-ID: <71993.c547127636@nixpkgs.nixlore.dev>
In-Reply-To: <71993@nixpkgs.nixlore.dev>
References: <71993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71993#issuecomment-547127636
X-GitHub-Login: jbmusso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gotten a bit farther, playing around with https://github.com/hercules-ci/arion/tree/8f2b953701420dc55f67e84d0023f686b6268e3b/examples/minimal (20191028 master)

```nix
# examples/minimal/arion-compose.nix

{ pkgs, ... }:
{
  config.docker-compose.services = {

    webserver = {
      service.useHostStore = true;
      service.command = [ "sh" "-c" ''
                  cd "$$WEB_ROOT"
                  ${pkgs.python3}/bin/python -m http.server
                '' ];
      service.ports = [
        "8000:8000" # host:container
      ];
      service.environment.WEB_ROOT = "${pkgs.nix.doc}/share/doc/nix/manual";
    };
  };
}
```
And then `arion up` command fails with this error:
```
[nix-shell:~/nix]$ arion up
/nix/store/7sidzyl6x6ddd1wbq4dx31rnaczpmfi7-docker-compose.yaml
Starting ed32e7c9f0a4_nix_webserver_1 ... done
Attaching to ed32e7c9f0a4_nix_webserver_1
ed32e7c9f0a4_nix_webserver_1 | standard_init_linux.go:211: exec user process caused "exec format error"
ed32e7c9f0a4_nix_webserver_1 exited with code 1
```

Here's the content of `/nix/store/7sidzyl6x6ddd1wbq4dx31rnaczpmfi7-docker-compose.yaml` file being generated:

```yaml
{
  "services": {
    "webserver": {
      "command": [
        "sh",
        "-c",
        "cd \"$$WEB_ROOT\"\n/nix/store/lqg58f3cnjrgwdhr70hwcf6b555iqnsf-python3-3.7.5/bin/python -m http.server\n"
      ],
      "environment": {
        "NIX_REMOTE": "",
        "WEB_ROOT": "/nix/store/xjdn9x3gncq27828hhck7hjk89id8mw8-nix-2.3.1-doc/share/doc/nix/manual"
      },
      "image": "arion-base:s089i6gj8kyabwvw06vi7pfahwlp3g0h",
      "ports": ["8000:8000"],
      "sysctls": {},
      "volumes": [
        "/nix/store:/nix/store:ro",
        "/nix/store/cr8cv5d6q6yd0yciw91knljhdpfx4yw6-container-system-env:/run/system:ro"
      ]
    }
  },
  "version": "3.4",
  "x-arion": {
    "images": [
      {
        "image": "/nix/store/s089i6gj8kyabwvw06vi7pfahwlp3g0h-docker-image-arion-base.tar.gz",
        "imageName": "arion-base",
        "imageTag": "s089i6gj8kyabwvw06vi7pfahwlp3g0h"
      }
    ],
    "serviceInfo": { "webserver": { "defaultExec": ["/bin/sh"] } }
  }
}
```

There could be a mix of `x86_64-darwin` and `x86_64-linux` somewhere.
