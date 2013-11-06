From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Wed, 06 Nov 2013 06:59:38 +0000
Message-ID: <1119.c27846638@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-27846638
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker: Thanks!

Unfortunately, there are still issues with virt-manager:
```
2013-11-06 07:55:39,920 (.virt-manager-wrapped:55): Error starting virt-manager
Traceback (most recent call last):
  File "/nix/store/ks8ps5r1cnp1w2556nlr7fgvpj8cbcfw-virt-manager-0.10.0/share/virt-manager/.virt-manager-wrapped", line 303, in <module>
    main()
  File "/nix/store/ks8ps5r1cnp1w2556nlr7fgvpj8cbcfw-virt-manager-0.10.0/share/virt-manager/.virt-manager-wrapped", line 267, in main
    from virtManager.engine import vmmEngine
  File "/nix/store/ks8ps5r1cnp1w2556nlr7fgvpj8cbcfw-virt-manager-0.10.0/share/virt-manager/virtManager/engine.py", line 45, in <module>
    from virtManager.details import vmmDetails
  File "/nix/store/ks8ps5r1cnp1w2556nlr7fgvpj8cbcfw-virt-manager-0.10.0/share/virt-manager/virtManager/details.py", line 37, in <module>
    from virtManager.console import vmmConsolePages
  File "/nix/store/ks8ps5r1cnp1w2556nlr7fgvpj8cbcfw-virt-manager-0.10.0/share/virt-manager/virtManager/console.py", line 27, in <module>
    from gi.repository import GtkVnc
  File "/nix/store/43qzlvlz7fykzhq347pfkdxcvxywkdlz-pygobject-3.0.4/lib/python2.7/site-packages/gi/importer.py", line 76, in load_module
    dynamic_module._load()
  File "/nix/store/43qzlvlz7fykzhq347pfkdxcvxywkdlz-pygobject-3.0.4/lib/python2.7/site-packages/gi/module.py", line 222, in _load
    version)
  File "/nix/store/43qzlvlz7fykzhq347pfkdxcvxywkdlz-pygobject-3.0.4/lib/python2.7/site-packages/gi/module.py", line 90, in __init__
    repository.require(namespace, version)
RepositoryError: Requiring namespace 'Gtk' version '2.0', but '3.0' is already loaded
```
