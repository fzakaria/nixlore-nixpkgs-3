From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libvirt: 5.4.0 -> 6.1.0
Date: Thu, 27 Feb 2020 14:03:16 +0000
Message-ID: <81161.c591987002@nixpkgs.nixlore.dev>
In-Reply-To: <81161@nixpkgs.nixlore.dev>
References: <81161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81161#issuecomment-591987002
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wedens error build. Used libvirt 6.0.0, needed 5.9.0
```
Executing setuptoolsBuildPhase
running bdist_wheel
running build
/nix/store/w6pfcj87889hgz0f77blq59z85mdrsh8-pkg-config-0.29.2/bin/pkg-config --print-errors --atleast-version=0.9.11 libvirt
/nix/store/bh447min7f6vqdw3x1iywr1vxyx4ix8y-python-2.7.17/bin/python2.7 generator.py libvirt /nix/store/4aqz37c2fdg3klqhxhji707ypzdcra96-libvirt-6.0.0/share/libvirt/api/libvirt-ap$
Found 478 functions in /nix/store/4aqz37c2fdg3klqhxhji707ypzdcra96-libvirt-6.0.0/share/libvirt/api/libvirt-api.xml
Found 0 functions in libvirt-override-api.xml
Generated 389 wrapper functions
/nix/store/bh447min7f6vqdw3x1iywr1vxyx4ix8y-python-2.7.17/bin/python2.7 generator.py libvirt-qemu /nix/store/4aqz37c2fdg3klqhxhji707ypzdcra96-libvirt-6.0.0/share/libvirt/api/libvi$
Found 5 functions in /nix/store/4aqz37c2fdg3klqhxhji707ypzdcra96-libvirt-6.0.0/share/libvirt/api/libvirt-qemu-api.xml
Found 0 functions in libvirt-qemu-override-api.xml
Generated 3 wrapper functions
Traceback (most recent call last):
  File "generator.py", line 2143, in <module>
    qemuBuildWrappers(sys.argv[1])
  File "generator.py", line 2008, in qemuBuildWrappers
    items.sort(key=lambda i: (int(i[1]), i[0]))
  File "generator.py", line 2008, in <lambda>
    items.sort(key=lambda i: (int(i[1]), i[0]))
ValueError: invalid literal for int() with base 10: 'VIR_DOMAIN_AGENT_RESPONSE_TIMEOUT_BLOCK'
error: command '/nix/store/bh447min7f6vqdw3x1iywr1vxyx4ix8y-python-2.7.17/bin/python2.7' failed with exit status 1

```
