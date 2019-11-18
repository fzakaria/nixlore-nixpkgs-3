From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fwupd:_1.2.10_=E2=86=92_1.3.3?=
Date: Mon, 18 Nov 2019 18:10:57 +0000
Message-ID: <73700.c555139291@nixpkgs.nixlore.dev>
In-Reply-To: <73700@nixpkgs.nixlore.dev>
References: <73700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73700#issuecomment-555139291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[1.3.3](https://github.com/fwupd/fwupd/blob/1.3.3/data/org.freedesktop.fwupd.metainfo.xml#L35-L69) does not seem to build:

```
Traceback (most recent call last):
  File "/nix/store/4gnmpf8fyw636czvqkqx10bdmxkj124l-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/mesonmain.py", line 127, in run
    return options.run_func(options)
  File "/nix/store/4gnmpf8fyw636czvqkqx10bdmxkj124l-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/minstall.py", line 514, in run
    installer.do_install(datafilename)
  File "/nix/store/4gnmpf8fyw636czvqkqx10bdmxkj124l-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/minstall.py", line 343, in do_install
    self.install_targets(d)
  File "/nix/store/4gnmpf8fyw636czvqkqx10bdmxkj124l-meson-0.51.2/lib/python3.7/site-packages/mesonbuild/minstall.py", line 436, in install_targets
    raise RuntimeError('File {!r} could not be found'.format(t.fname))
RuntimeError: File 'plugins/uefi/efi/fwupdx64.efi' could not be found
FAILED: meson-install
/nix/store/4gnmpf8fyw636czvqkqx10bdmxkj124l-meson-0.51.2/bin/meson install --no-rebuild
```

Most likely because of this:

```
[1/2] Generating fwupdx64.efi with a custom command.
/build/fwupd-1.3.3/plugins/uefi/efi/generate_binary.sh: line 3: which: not found
/build/fwupd-1.3.3/plugins/uefi/efi/generate_binary.sh: line 4: which: not found
/build/fwupd-1.3.3/plugins/uefi/efi/generate_binary.sh: line 6: -j: not found
```
