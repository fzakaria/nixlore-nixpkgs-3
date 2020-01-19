From: "nloomans" <nloomans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: failed to build python3.7-pycurl-7.43.0.3: tests failed.
Date: Sun, 19 Jan 2020 14:32:11 +0000
Message-ID: <78030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78030
X-GitHub-Login: nloomans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm running `https://nixos.org/channels/nixos-unstable`. I updated my channel using `sudo nix-channel --update` and ran `sudo nixos-rebuild switch`.

I got the following output:
```
➜  ~ sudo nixos-rebuild switch
[sudo] password for cyborg: 
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/slqark5awh1nfi1xh2qj0nbz2fijf94y-python3.7-pycurl-7.43.0.3.drv
  /nix/store/1ykcwhcxpd03gsld7jhmdj1b7rfymng3-system-config-printer-1.5.12.drv
  /nix/store/2w0i01ni3rfxlyg9zcfksgvs4p2csykm-system-shutdown.drv
  /nix/store/7fwpgkql7w064v4vi8vxmm7jap6qi8vw-nvidia-x11-440.44-4.19.96.drv
  /nix/store/3y2y2g4a3sv1r20qfyd3kmbi8wy4nwcg-opengl-drivers.drv
  /nix/store/4589rg1cgr5zjgaf53dy56g5id9zk7ai-hwdb.bin.drv
  /nix/store/4v32whqm83cw3nad46zp5jhf2m09s2j4-nvidia-persistenced-440.44.drv
  /nix/store/m1sx4pnbym1g5w8iczdamxwndmnbirwf-xserver.conf.drv
  /nix/store/l7dwyp38js8cpgbwkr9c5yddvk9lracb-xserver-wrapper.drv
  /nix/store/5cxgs24n5b2piw1v8i141ryvgy13ds1r-sddm.conf.drv
  /nix/store/xsh8ascmr2c6rfnj0ym9mx74vrrgz3h4-nvidia-settings-440.44.drv
  /nix/store/phlphdfv1y144wf9bwsx6sl3yin5xgm7-system-path.drv
  /nix/store/7g6b0p6mqgbmxb2spy4k16z2nf2xmc2p-unit-polkit.service.drv
  /nix/store/88kn1vnkjljzj38mnrc61cgi22xpkl0m-unit-systemd-udevd.service.drv
  /nix/store/dvw7xrrp2dijwchdidkhs04nllyrvjld-linux-4.19.96-modules.drv
  /nix/store/q6l0jl5j00pgzvwglayz11aysjb4bchl-linux-4.19.96-modules-shrunk.drv
  /nix/store/b4h4rnf342b154sc5b7g9ghh1d1qqh2c-stage-1-init.sh.drv
  /nix/store/m8ikwiz3jca3bfsq606a6i1vg9yagvvk-unit-systemd-fsck-.service.drv
  /nix/store/qq3y2c2py0ny8bhc1p4019w6fwpx83zk-dbus-1.drv
  /nix/store/v6p1wshg8h5cmbaj6pi4vrznwx551kkn-unit-dbus.service.drv
  /nix/store/lhsswyckfdh0b5fznnsvcwngi07w69x2-system-units.drv
  /nix/store/wxv30nhsz8s8y0hxjrnpv3s68zcndq8m-system-generators.drv
  /nix/store/x07813q06qqsa91dmknr01wdkxphanvy-etc-nixos.conf.drv
  /nix/store/pyxfvsgl7xznl6rfy5hp92ywiirxcnyx-unit-dbus.service.drv
  /nix/store/x1kwd6gq6wjlcd0sfz3d2h3cvgzlzv3s-user-units.drv
  /nix/store/x37rzqx3sr9bjx9jjdpi9pvqbxrqik6l-udev-rules.drv
  /nix/store/kvxfmnwpyd5b4kcg37arjvpin35qvf13-etc.drv
  /nix/store/q1nqiyzh1fi6dj99m48y1xrcxj17wxyf-kernel-modules.drv
  /nix/store/q3br1ci9vymcals6lxg6syshik3c0bhx-initrd-linux-4.19.96.drv
  /nix/store/rgw15fzmzrdd56flp6gpdncpxri990la-nixos-system-noah-laptop-20.03pre209690.c438ce12a85.drv
building '/nix/store/7fwpgkql7w064v4vi8vxmm7jap6qi8vw-nvidia-x11-440.44-4.19.96.drv'...
building '/nix/store/slqark5awh1nfi1xh2qj0nbz2fijf94y-python3.7-pycurl-7.43.0.3.drv'...
unpacking sources
tail: error writing 'standard output': Broken pipe
Creating directory NVIDIA-Linux-x86_64-440.44
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing setuptools-check-hook
unpacking sources
unpacking source archive /nix/store/dib7pza9c0i6pz2d1qhbb9jpgj5hsbng-pycurl-7.43.0.3.tar.gz
source root is pycurl-7.43.0.3
setting SOURCE_DATE_EPOCH to timestamp 1560750969 of file pycurl-7.43.0.3/setup.cfg
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
Using curl-config (libcurl 7.67.0)
Using SSL library: OpenSSL/LibreSSL/BoringSSL
running bdist_wheel
running build
running build_py
creating build
creating build/lib.linux-x86_64-3.7
creating build/lib.linux-x86_64-3.7/curl
copying python/curl/__init__.py -> build/lib.linux-x86_64-3.7/curl
running build_ext
building 'pycurl' extension
creating build/temp.linux-x86_64-3.7
creating build/temp.linux-x86_64-3.7/src
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/docstrings.c -o build/temp.linux-x86_64-3.7/src/docstrings.o
Verifying archive integrity... OK
Uncompressing NVIDIA Accelerated Graphics Driver for Linux-x86_64 440.44/nix/store/sj4pj7j2075q4kqmlw1bfyif9h8x17z9-NVIDIA-Linux-x86_64-440.44.run: line 699: /build/makeself.hoVdxe2o/xz: No such file or directory
tail: error writing 'standard output': Broken pipe
/nix/store/sj4pj7j2075q4kqmlw1bfyif9h8x17z9-NVIDIA-Linux-x86_64-440.44.run: line 690: /dev/tty: No such device or address

/nix/store/ya7i4fq09q27mkf0jc5g9n6mld6q9wdn-builder.sh: line 10:     5 Terminated              sh $src -x
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/easy.c -o build/temp.linux-x86_64-3.7/src/easy.o
./libEGL_nvidia.so.440.44
./libnvidia-encode.so.440.44
./nvidia-modprobe
./pkg-history.txt
./libEGL.so.440.44
./NVIDIA_Changelog
./nvidia-cuda-mps-control
./makeself-help-script.sh
./nvidia-settings
./nvidia-settings.1.gz
./libnvidia-rtcore.so.440.44
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/easycb.c -o build/temp.linux-x86_64-3.7/src/easycb.o
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/easyinfo.c -o build/temp.linux-x86_64-3.7/src/easyinfo.o
./libGLESv1_CM_nvidia.so.440.44
./README.txt
./10_nvidia_wayland.json
./libnvoptix.so.440.44
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/easyopt.c -o build/temp.linux-x86_64-3.7/src/easyopt.o
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/easyperform.c -o build/temp.linux-x86_64-3.7/src/easyperform.o
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/module.c -o build/temp.linux-x86_64-3.7/src/module.o
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/multi.c -o build/temp.linux-x86_64-3.7/src/multi.o
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/oscompat.c -o build/temp.linux-x86_64-3.7/src/oscompat.o
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/pythoncompat.c -o build/temp.linux-x86_64-3.7/src/pythoncompat.o
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/share.c -o build/temp.linux-x86_64-3.7/src/share.o
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/stringcompat.c -o build/temp.linux-x86_64-3.7/src/stringcompat.o
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/threadsupport.c -o build/temp.linux-x86_64-3.7/src/threadsupport.o
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DPYCURL_VERSION="7.43.0.3" -DHAVE_CURL_SSL=1 -DHAVE_CURL_OPENSSL=1 -DHAVE_CURL_SSL=1 -I/nix/store/iy840m1m60kzrpl2wgn70gq157zb72y3-curl-7.67.0-dev/include -I/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/include/python3.7m -c src/util.c -o build/temp.linux-x86_64-3.7/src/util.o
./nvidia-cuda-mps-control.1.gz
./mkprecompiled
./libnvidia-tls.so.440.44
./libnvcuvid.so.440.44
./libnvidia-glcore.so.440.44
gcc -pthread -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.30.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.30.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.1-20190112/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1d/lib build/temp.linux-x86_64-3.7/src/docstrings.o build/temp.linux-x86_64-3.7/src/easy.o build/temp.linux-x86_64-3.7/src/easycb.o build/temp.linux-x86_64-3.7/src/easyinfo.o build/temp.linux-x86_64-3.7/src/easyopt.o build/temp.linux-x86_64-3.7/src/easyperform.o build/temp.linux-x86_64-3.7/src/module.o build/temp.linux-x86_64-3.7/src/multi.o build/temp.linux-x86_64-3.7/src/oscompat.o build/temp.linux-x86_64-3.7/src/pythoncompat.o build/temp.linux-x86_64-3.7/src/share.o build/temp.linux-x86_64-3.7/src/stringcompat.o build/temp.linux-x86_64-3.7/src/threadsupport.o build/temp.linux-x86_64-3.7/src/util.o -L/nix/store/pdgjvpxkv1l1cq1rkn1sspvj0cqyk38x-curl-7.67.0/lib -L/nix/store/s7vw8y02cqzx8bnjxl4bkhlnwvz6ws1s-python3-3.7.6/lib -lcrypto -lssl -lcurl -lpython3.7m -o build/lib.linux-x86_64-3.7/pycurl.cpython-37m-x86_64-linux-gnu.so
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
copying build/lib.linux-x86_64-3.7/pycurl.cpython-37m-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/curl
copying build/lib.linux-x86_64-3.7/curl/__init__.py -> build/bdist.linux-x86_64/wheel/curl
running install_data
creating build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data
creating build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data
creating build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share
creating build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc
creating build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl
copying AUTHORS -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl
copying ChangeLog -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl
copying COPYING-LGPL -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl
copying COPYING-MIT -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl
copying INSTALL.rst -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl
copying README.rst -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl
copying RELEASE-NOTES.rst -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl
creating build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples
copying examples/basicfirst.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples
copying examples/xmlrpc_curl.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples
copying examples/sfquery.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples
copying examples/opensocketexception.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples
copying examples/linksys.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples
copying examples/ssh_keyfunction.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples
copying examples/retriever-multi.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples
copying examples/retriever.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples
copying examples/file_upload.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples
copying examples/smtp.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples
creating build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/get_python3_https.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/get_python2.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/write_file.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/put_buffer.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/put_file.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/file_upload_buffer.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/get.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/follow_redirect.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/get_python3.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/response_headers.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/file_upload_real_fancy.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/response_info.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/get_python2_https.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/file_upload_real.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
copying examples/quickstart/form_post.py -> build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart
running install_egg_info
running egg_info
writing pycurl.egg-info/PKG-INFO
writing dependency_links to pycurl.egg-info/dependency_links.txt
writing top-level names to pycurl.egg-info/top_level.txt
reading manifest file 'pycurl.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'src/Makefile'
writing manifest file 'pycurl.egg-info/SOURCES.txt'
Copying pycurl.egg-info to build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3-py3.7.egg-info
running install_scripts
adding license file "COPYING-LGPL" (matched pattern "COPYING*")
adding license file "COPYING-MIT" (matched pattern "COPYING*")
adding license file "AUTHORS" (matched pattern "AUTHORS*")
creating build/bdist.linux-x86_64/wheel/pycurl-7.43.0.3.dist-info/WHEEL
creating 'dist/pycurl-7.43.0.3-cp37-cp37m-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'pycurl.cpython-37m-x86_64-linux-gnu.so'
adding 'curl/__init__.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/AUTHORS'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/COPYING-LGPL'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/COPYING-MIT'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/ChangeLog'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/INSTALL.rst'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/README.rst'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/RELEASE-NOTES.rst'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/basicfirst.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/file_upload.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/linksys.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/opensocketexception.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/retriever-multi.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/retriever.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/sfquery.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/smtp.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/ssh_keyfunction.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/xmlrpc_curl.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/file_upload_buffer.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/file_upload_real.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/file_upload_real_fancy.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/follow_redirect.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/form_post.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/get.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/get_python2.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/get_python2_https.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/get_python3.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/get_python3_https.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/put_buffer.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/put_file.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/response_headers.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/response_info.py'
adding 'pycurl-7.43.0.3.data/data/share/doc/pycurl/examples/quickstart/write_file.py'
adding 'pycurl-7.43.0.3.dist-info/AUTHORS'
adding 'pycurl-7.43.0.3.dist-info/COPYING-LGPL'
adding 'pycurl-7.43.0.3.dist-info/COPYING-MIT'
adding 'pycurl-7.43.0.3.dist-info/METADATA'
adding 'pycurl-7.43.0.3.dist-info/WHEEL'
adding 'pycurl-7.43.0.3.dist-info/top_level.txt'
adding 'pycurl-7.43.0.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/pycurl-7.43.0.3/dist /build/pycurl-7.43.0.3
./kernel/
./kernel/common/
./kernel/common/inc/
./kernel/common/inc/xapi-sdk.h
./kernel/common/inc/nvCpuUuid.h
./kernel/common/inc/nv-kthread-q.h
./kernel/common/inc/uvmtypes.h
./kernel/common/inc/nv-linux.h
./kernel/common/inc/cpuopsys.h
./kernel/common/inc/nv-gpu-info.h
./kernel/common/inc/nvkms-api-types.h
./kernel/common/inc/nv-memdbg.h
./kernel/common/inc/nv-register-module.h
./kernel/common/inc/nvstatuscodes.h
./kernel/common/inc/nvstatus.h
./kernel/common/inc/nv-timer.h
./kernel/common/inc/nvkms-format.h
./kernel/common/inc/nv-retpoline.h
./kernel/common/inc/nv-misc.h
./kernel/common/inc/nv_uvm_interface.h
./kernel/common/inc/nvlimits.h
./kernel/common/inc/nvkms-kapi.h
./kernel/common/inc/nvtypes.h
./kernel/common/inc/nv-pci.h
./kernel/common/inc/nv-time.h
./kernel/common/inc/nv-list-helpers.h
./kernel/common/inc/conftest.h
./kernel/common/inc/nv-mm.h
./kernel/common/inc/nv-kref.h
./kernel/common/inc/nv.h
./kernel/common/inc/nv-pgprot.h
./kernel/common/inc/nvmisc.h
./kernel/common/inc/nv_speculation_barrier.h
./kernel/common/inc/nvgputypes.h
./kernel/common/inc/os-interface.h
./kernel/common/inc/nv-modeset-interface.h
./kernel/common/inc/nv-msi.h
./kernel/common/inc/nv-kernel-interface-api.h
./kernel/common/inc/nv-hypervisor.h
./kernel/common/inc/nvipmi.h
./kernel/common/inc/nv-procfs.h
./kernel/common/inc/nv-lock.h
./kernel/common/inc/nv_uvm_types.h
./kernel/common/inc/nv-proto.h
./kernel/Kbuild
./kernel/nvidia-drm/
./kernel/nvidia-drm/nvidia-drm-encoder.h
./kernel/nvidia-drm/nvidia-drm-connector.c
./kernel/nvidia-drm/nvidia-drm-utils.h
./kernel/nvidia-drm/nvidia-drm-encoder.c
./kernel/nvidia-drm/nvidia-drm-gem.c
./kernel/nvidia-drm/nv-pci-table.c
./kernel/nvidia-drm/nvidia-drm-modeset.c
./kernel/nvidia-drm/nvidia-drm-linux.c
./kernel/nvidia-drm/nvidia-dma-fence-helper.h
./kernel/nvidia-drm/nvidia-drm-drv.c
./kernel/nvidia-drm/nvidia-drm-ioctl.h
./kernel/nvidia-drm/nvidia-drm-prime-fence.c
./kernel/nvidia-drm/nvidia-drm-modeset.h
./kernel/nvidia-drm/nv-pci-table.h
./kernel/nvidia-drm/nvidia-drm-priv.h
./kernel/nvidia-drm/nvidia-drm-fb.c
./kernel/nvidia-drm/nvidia-drm-gem-user-memory.c
./kernel/nvidia-drm/nvidia-drm.c
./kernel/nvidia-drm/nvidia-drm-gem-user-memory.h
./kernel/nvidia-drm/nvidia-drm-crtc.h
./kernel/nvidia-drm/nvidia-drm.h
./kernel/nvidia-drm/nvidia-drm-helper.h
./kernel/nvidia-drm/nvidia-drm-gem.h
./kernel/nvidia-drm/nvidia-drm.Kbuild
./kernel/nvidia-drm/nvidia-drm-drv.h
./kernel/nvidia-drm/nvidia-drm-conftest.h
./kernel/nvidia-drm/nvidia-drm-connector.h
./kernel/nvidia-drm/nvidia-drm-gem-nvkms-memory.c
./kernel/nvidia-drm/nvidia-drm-helper.c
./kernel/nvidia-drm/nvidia-drm-utils.c
./kernel/nvidia-drm/nvidia-drm-os-interface.h
./kernel/nvidia-drm/nvidia-drm-fb.h
./kernel/nvidia-drm/nvidia-drm-gem-nvkms-memory.h
./kernel/nvidia-drm/nvidia-drm-prime-fence.h
./kernel/nvidia-drm/nvidia-drm-crtc.c
./kernel/nvidia-modeset/
./kernel/nvidia-modeset/nv-kthread-q.c
./kernel/nvidia-modeset/nvidia-modeset-linux.c
./kernel/nvidia-modeset/nvkms.h
./kernel/nvidia-modeset/nvkms-ioctl.h
./kernel/nvidia-modeset/nvidia-modeset-os-interface.h
./kernel/nvidia-modeset/nvidia-modeset.Kbuild
./kernel/nvidia-modeset/nv-modeset-kernel.o_binary
./kernel/dkms.conf
./kernel/Makefile
./kernel/nvidia-uvm/
./kernel/nvidia-uvm/uvm8_push_macros.h
./kernel/nvidia-uvm/uvm8_perf_events.h
./kernel/nvidia-uvm/uvm8_pmm_gpu.c
./kernel/nvidia-uvm/uvm8_test_rng.h
./kernel/nvidia-uvm/uvm8_gpu_access_counters.c
./kernel/nvidia-uvm/clc365.h
./kernel/nvidia-uvm/uvm_linux_ioctl.h
./kernel/nvidia-uvm/uvm8_range_tree_test.c
./kernel/nvidia-uvm/clc46f.h
./kernel/nvidia-uvm/clc06f.h
./kernel/nvidia-uvm/uvm8_kepler_host.c
./kernel/nvidia-uvm/uvm8_gpu.c
./kernel/nvidia-uvm/clc5b5.h
./kernel/nvidia-uvm/uvm8_va_block.c
./kernel/nvidia-uvm/uvm8_lock.c
./kernel/nvidia-uvm/uvm8_perf_heuristics.h
./kernel/nvidia-uvm/nvstatus.c
./kernel/nvidia-uvm/uvm8_lock.h
./kernel/nvidia-uvm/uvm8_turing_fault_buffer.h
./kernel/nvidia-uvm/uvm_linux.h
./kernel/nvidia-uvm/uvm8_maxwell.c
./kernel/nvidia-uvm/cla06fsubch.h
./kernel/nvidia-uvm/uvm8_page_tree_test.c
./kernel/nvidia-uvm/uvm8_perf_module.c
./kernel/nvidia-uvm/nvidia-uvm-sources.Kbuild
./kernel/nvidia-uvm/uvm8_ats_faults.c
./kernel/nvidia-uvm/uvm8_va_range.c
./kernel/nvidia-uvm/uvm8_kvmalloc_test.c
./kernel/nvidia-uvm/nv-kthread-q-selftest.c
./kernel/nvidia-uvm/uvm8_mmu.c
./kernel/nvidia-uvm/clc1b5.h
./kernel/nvidia-uvm/uvm8_pmm_sysmem.c
./kernel/nvidia-uvm/uvm_linux.c
./kernel/nvidia-uvm/uvm8_channel_test.c
./kernel/nvidia-uvm/uvm8_user_channel.c
./kernel/nvidia-uvm/uvm8_migrate.c
./kernel/nvidia-uvm/nvCpuUuid.c
./kernel/nvidia-uvm/nv-kthread-q.c
./kernel/nvidia-uvm/uvm8_gpu_semaphore_test.c
./kernel/nvidia-uvm/uvm8_perf_module.h
./kernel/nvidia-uvm/uvm8_gpu_isr.c
./kernel/nvidia-uvm/uvm8_kvmalloc.c
./kernel/nvidia-uvm/uvm8_test.c
./kernel/nvidia-uvm/uvm_debug_optimized.c
./kernel/nvidia-uvm/uvm8_volta_host.c
./kernel/nvidia-uvm/uvm8_gpu_replayable_faults.h
./kernel/nvidia-uvm/uvm8_mem.c
./kernel/nvidia-uvm/uvm8_populate_pageable.c
./kernel/nvidia-uvm/clc3b5.h
./kernel/nvidia-uvm/uvm8_ats_ibm.c
./kernel/nvidia-uvm/uvm8_tlb_batch.c
./kernel/nvidia-uvm/uvm8_rm_mem_test.c
./kernel/nvidia-uvm/clb0b5.h
./kernel/nvidia-uvm/uvm8_thread_context.h
./kernel/nvidia-uvm/nvidia-uvm.Kbuild
./kernel/nvidia-uvm/uvm8_ce_test.c
./kernel/nvidia-uvm/uvm8_procfs.h
./kernel/nvidia-uvm/uvm_common.h
./kernel/nvidia-uvm/uvm8_migrate_pageable.c
./kernel/nvidia-uvm/uvm8_pascal_mmu.c
./kernel/nvidia-uvm/uvm8_pascal_fault_buffer.c
./kernel/nvidia-uvm/uvm8_lock_test.c
./kernel/nvidia-uvm/uvm8_kvmalloc.h
./kernel/nvidia-uvm/uvm8_perf_heuristics.c
./kernel/nvidia-uvm/uvm8_range_group_tree_test.c
./kernel/nvidia-uvm/uvm8_va_space_mm.h
./kernel/nvidia-uvm/uvm8_perf_utils_test.c
./kernel/nvidia-uvm/uvm8_tlb_batch.h
./kernel/nvidia-uvm/uvm8_migrate_pageable.h
./kernel/nvidia-uvm/uvm8_ats_ibm.h
./kernel/nvidia-uvm/uvm8_migrate.h
./kernel/nvidia-uvm/uvm8_range_allocator.c
./kernel/nvidia-uvm/uvm8_mem.h
./kernel/nvidia-uvm/uvm8_thread_context.c
./kernel/nvidia-uvm/uvm8_volta_fault_buffer.c
./kernel/nvidia-uvm/uvm8_test_ioctl.h
./kernel/nvidia-uvm/uvm8_perf_utils.c
./kernel/nvidia-uvm/uvm8_volta_mmu.c
./kernel/nvidia-uvm/uvm8_turing.c
./kernel/nvidia-uvm/uvm8_va_block.h
./kernel/nvidia-uvm/uvm8_turing_host.c
./kernel/nvidia-uvm/clc076.h
./kernel/nvidia-uvm/uvm8_pascal_fault_buffer.h
./kernel/nvidia-uvm/uvm8_hal.h
./kernel/nvidia-uvm/uvm8_range_group.c
./kernel/nvidia-uvm/uvm8_gpu_semaphore.h
./kernel/nvidia-uvm/uvm8_fault_buffer_flush_test.c
./kernel/nvidia-uvm/uvm8_pmm_test.c
./kernel/nvidia-uvm/uvm8_va_space.c
./kernel/nvidia-uvm/uvm8_perf_prefetch.h
./kernel/nvidia-uvm/uvm8_mmu.h
./kernel/nvidia-uvm/ctrl2080mc.h
./kernel/nvidia-uvm/uvm8_volta_access_counter_buffer.c
./kernel/nvidia-uvm/uvm8_gpu.h
./kernel/nvidia-uvm/uvm8_gpu_isr.h
./kernel/nvidia-uvm/uvm_utils.h
./kernel/nvidia-uvm/uvm8_extern_decl.h
./kernel/nvidia-uvm/uvm8_pte_batch.h
./kernel/nvidia-uvm/uvm8_pmm_gpu.h
./kernel/nvidia-uvm/uvm8_map_external.h
./kernel/nvidia-uvm/uvm8_test_rng.c
./kernel/nvidia-uvm/uvm8_pmm_sysmem_test.c
./kernel/nvidia-uvm/uvm8_pushbuffer.c
./kernel/nvidia-uvm/uvm8_hmm.h
./kernel/nvidia-uvm/uvm8_tracker.c
./kernel/nvidia-uvm/uvm8_map_external.c
./kernel/nvidia-uvm/uvm.h
./kernel/nvidia-uvm/uvm8_forward_decl.h
./kernel/nvidia-uvm/uvm8_hmm.c
./kernel/nvidia-uvm/uvm8_va_space_mm.c
./kernel/nvidia-uvm/uvm8_range_allocator_test.c
./kernel/nvidia-uvm/uvm8_gpu_non_replayable_faults.c
./kernel/nvidia-uvm/uvm8_range_tree.c
./kernel/nvidia-uvm/uvm8_gpu_replayable_faults.c
./kernel/nvidia-uvm/uvm8_va_block_test.c
./kernel/nvidia-uvm/uvm8_perf_thrashing.h
./kernel/nvidia-uvm/uvm8_thread_context_test.c
./kernel/nvidia-uvm/uvm8_tools.h
./kernel/nvidia-uvm/uvm8_pascal_host.c
./kernel/nvidia-uvm/uvm8_range_tree.h
./kernel/nvidia-uvm/uvm8_perf_events.c
./kernel/nvidia-uvm/uvm8_get_rm_ptes_test.c
./kernel/nvidia-uvm/uvm8_mmu_test.c
./kernel/nvidia-uvm/uvm8_peer_identity_mappings_test.c
./kernel/nvidia-uvm/uvm8_push.h
./kernel/nvidia-uvm/uvm8_processors.h
./kernel/nvidia-uvm/uvm8_kepler_mmu.c
./kernel/nvidia-uvm/uvm8_range_group.h
./kernel/nvidia-uvm/hwref/
./kernel/nvidia-uvm/hwref/turing/
./kernel/nvidia-uvm/hwref/turing/tu102/
./kernel/nvidia-uvm/hwref/turing/tu102/dev_fault.h
./kernel/nvidia-uvm/hwref/turing/tu102/dev_mmu.h
./kernel/nvidia-uvm/hwref/volta/
./kernel/nvidia-uvm/hwref/volta/gv100/
./kernel/nvidia-uvm/hwref/volta/gv100/dev_fault.h
./kernel/nvidia-uvm/hwref/volta/gv100/dev_fb.h
./kernel/nvidia-uvm/hwref/volta/gv100/dev_mmu.h
./kernel/nvidia-uvm/hwref/pascal/
./kernel/nvidia-uvm/hwref/pascal/gp100/
./kernel/nvidia-uvm/hwref/pascal/gp100/dev_fault.h
./kernel/nvidia-uvm/hwref/pascal/gp100/dev_fb.h
./kernel/nvidia-uvm/hwref/pascal/gp100/dev_mmu.h
./kernel/nvidia-uvm/hwref/kepler/
./kernel/nvidia-uvm/hwref/kepler/gk104/
./kernel/nvidia-uvm/hwref/kepler/gk104/dev_mmu.h
./kernel/nvidia-uvm/uvm_ioctl.h
./kernel/nvidia-uvm/cla0b5.h
./kernel/nvidia-uvm/uvm8_perf_thrashing.c
./kernel/nvidia-uvm/uvm8_hal.c
./kernel/nvidia-uvm/uvm8_perf_utils.h
./kernel/nvidia-uvm/uvm8_volta_fault_buffer.h
./kernel/nvidia-uvm/cla16f.h
./kernel/nvidia-uvm/uvm_common.c
./kernel/nvidia-uvm/uvm8_push_test.c
./kernel/nvidia-uvm/uvm8_va_space.h
./kernel/nvidia-uvm/uvm8_rm_mem.c
./kernel/nvidia-uvm/clb069.h
./kernel/nvidia-uvm/uvm8_kepler.c
./kernel/nvidia-uvm/uvm8_pascal.c
./kernel/nvidia-uvm/clc0b5.h
./kernel/nvidia-uvm/uvm8_turing_mmu.c
./kernel/nvidia-uvm/uvm8_tracker_test.c
./kernel/nvidia-uvm/clb06f.h
./kernel/nvidia-uvm/uvm8_pte_batch.c
./kernel/nvidia-uvm/uvm8_pushbuffer.h
./kernel/nvidia-uvm/uvm8_api.h
./kernel/nvidia-uvm/uvm8_hal_types.h
./kernel/nvidia-uvm/uvm8_test.h
./kernel/nvidia-uvm/uvm8_tracker.h
./kernel/nvidia-uvm/uvm8_global.h
./kernel/nvidia-uvm/uvm8.c
./kernel/nvidia-uvm/uvm8_tools_init.h
./kernel/nvidia-uvm/uvm8_populate_pageable.h
./kernel/nvidia-uvm/uvm8_perf_module_test.c
./kernel/nvidia-uvm/uvm8_maxwell_host.c
./kernel/nvidia-uvm/uvm8_tools.c
./kernel/nvidia-uvm/uvm8_range_allocator.h
./kernel/nvidia-uvm/uvm8_ats_faults.h
./kernel/nvidia-uvm/clc36f.h
./kernel/nvidia-uvm/uvm_unit_test.h
./kernel/nvidia-uvm/uvm8_rm_mem.h
./kernel/nvidia-uvm/uvm8_user_channel.h
./kernel/nvidia-uvm/uvm8_channel.c
./kernel/nvidia-uvm/uvm8_push.c
./kernel/nvidia-uvm/uvm8_kepler_ce.c
./kernel/nvidia-uvm/uvm_utils.c
./kernel/nvidia-uvm/uvm8_perf_events_test.c
./kernel/nvidia-uvm/uvm8_policy.c
./kernel/nvidia-uvm/uvm8_channel.h
./kernel/nvidia-uvm/cla06f.h
./kernel/nvidia-uvm/uvm8_mem_test.c
./kernel/nvidia-uvm/uvm8_gpu_semaphore.c
./kernel/nvidia-uvm/uvm8_pascal_ce.c
./kernel/nvidia-uvm/uvm8_va_block_types.h
./kernel/nvidia-uvm/uvm8_va_range.h
./kernel/nvidia-uvm/uvm8_pmm_sysmem.h
./kernel/nvidia-uvm/uvm8_perf_prefetch.c
./kernel/nvidia-uvm/uvm8_volta.c
./kernel/nvidia-uvm/uvm8_gpu_non_replayable_faults.h
./kernel/nvidia-uvm/uvm8_global.c
./kernel/nvidia-uvm/uvm8_gpu_access_counters.h
./kernel/nvidia-uvm/clc369.h
./kernel/nvidia-uvm/uvm8_procfs.c
./kernel/nvidia/
./kernel/nvidia/os-mlock.c
./kernel/nvidia/nv.c
./kernel/nvidia/nv-p2p.h
./kernel/nvidia/nv_gpu_ops.h
./kernel/nvidia/nvidia.Kbuild
./kernel/nvidia/nv-pci-table.c
./kernel/nvidia/nv-mempool.c
./kernel/nvidia/export_nvswitch.h
./kernel/nvidia/nv-kthread-q.c
./kernel/nvidia/nv-procfs.c
./kernel/nvidia/nv-usermap.c
./kernel/nvidia/nv-msi.c
./kernel/nvidia/os-interface.c
./kernel/nvidia/nv-dma.c
./kernel/nvidia/ioctl_nvswitch.h
./kernel/nvidia/nv-acpi.c
./kernel/nvidia/nv-pat.c
./kernel/nvidia/nv-report-err.c
./kernel/nvidia/nv-pci-table.h
./kernel/nvidia/nv-rsync.c
./kernel/nvidia/nv-reg.h
./kernel/nvidia/rmp2pdefines.h
./kernel/nvidia/nv-rsync.h
./kernel/nvidia/nv-pci.c
./kernel/nvidia/nvlink_common.h
./kernel/nvidia/os-usermap.c
./kernel/nvidia/nv-frontend.h
./kernel/nvidia/nv-vm.c
./kernel/nvidia/linux_nvswitch.c
./kernel/nvidia/os-registry.c
./kernel/nvidia/nv-ibmnpu.c
./kernel/nvidia/nv-mmap.c
./kernel/nvidia/nv-memdbg.c
./kernel/nvidia/nv_uvm_interface.c
./kernel/nvidia/nv-i2c.c
./kernel/nvidia/nvlink_linux.h
./kernel/nvidia/nvlink_errors.h
./kernel/nvidia/os-pci.c
./kernel/nvidia/nv-cray.c
./kernel/nvidia/nvidia-sources.Kbuild
./kernel/nvidia/nv-p2p.c
./kernel/nvidia/nvlink_export.h
./kernel/nvidia/nv-vtophys.c
./kernel/nvidia/nv-modeset-interface.c
./kernel/nvidia/nv-kernel.o_binary
Processing ./pycurl-7.43.0.3-cp37-cp37m-linux_x86_64.whl
Installing collected packages: pycurl
Successfully installed pycurl-7.43.0.3
/build/pycurl-7.43.0.3
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4lsqp8v4yz6c1j83dqm67a5m33kni09d-python3.7-pycurl-7.43.0.3
shrinking /nix/store/4lsqp8v4yz6c1j83dqm67a5m33kni09d-python3.7-pycurl-7.43.0.3/lib/python3.7/site-packages/pycurl.cpython-37m-x86_64-linux-gnu.so
strip is /nix/store/x5m45fcnky99r0k41kmdwmjb7zw5k4z4-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4lsqp8v4yz6c1j83dqm67a5m33kni09d-python3.7-pycurl-7.43.0.3/lib
patching script interpreter paths in /nix/store/4lsqp8v4yz6c1j83dqm67a5m33kni09d-python3.7-pycurl-7.43.0.3
checking for references to /build/ in /nix/store/4lsqp8v4yz6c1j83dqm67a5m33kni09d-python3.7-pycurl-7.43.0.3...
running install tests
============================= test session starts ==============================
platform linux -- Python 3.7.6, pytest-5.3.2, py-1.8.1, pluggy-0.13.1
rootdir: /build/pycurl-7.43.0.3
plugins: flaky-3.6.1
./kernel/nvidia/nv-report-err.h
./kernel/nvidia/nv-frontend.c
./kernel/nvidia/nvlink_linux.c
./kernel/nvidia/nv-pat.h
./kernel/nvidia/nv-ibmnpu.h
./kernel/nvidia/nvlink_pci.h
./kernel/nvidia/nvlink_proto.h
./kernel/conftest.sh
./nvidia-resume.service
./libnvidia-opencl.so.440.44
./libnvidia-cfg.so.440.44
./nvidia-debugdump
./LICENSE
./libGLESv1_CM.so.1.2.0
./libOpenCL.so.1.0.0
./nvidia-modprobe.1.gz
./nvidia-xconfig
./nvidia-cuda-mps-server
./makeself.sh
./libnvidia-ml.so.440.44
./nvidia-persistenced
./libnvidia-eglcore.so.440.44
collected 389 items / 9 deselected / 380 selected                              

tests/cadata_test.py ...                                                 [  0%]
tests/certinfo_test.py ....                                              [  1%]
tests/close_socket_cb_test.py .....                                      [  3%]
tests/curl_object_test.py ......................                         [  8%]
tests/debug_test.py ..                                                   [  9%]
tests/default_write_cb_test.py .                                         [  9%]
tests/error_constants_test.py ....                                       [ 10%]
tests/error_test.py ....                                                 [ 11%]
./nvidia.icd
./libEGL.so.1.1.0
./libnvidia-gtk3.so.440.44
tests/failonerror_test.py .s.                                            [ 12%]
tests/ftp_test.py sss                                                    [ 13%]
tests/global_init_test.py ...                                            [ 14%]
tests/header_cb_test.py .                                                [ 14%]
tests/header_test.py .....                                               [ 15%]
tests/high_level_curl_test.py .                                          [ 16%]
tests/info_constants_test.py .                                           [ 16%]
./nvidia_icd.json
./libGLdispatch.so.0
tests/internals_test.py ................                                 [ 20%]
./libnvidia-gtk2.so.440.44
./libnvidia-glvkspirv.so.440.44
./nvidia-application-profiles-440.44-rc
./libnvidia-fatbinaryloader.so.440.44
./libnvidia-ifr.so.440.44
./10_nvidia.json
./libnvidia-cbl.so.440.44
./libnvidia-compiler.so.440.44
./libGL.la
./nvidia-sleep.sh
./nvidia-persistenced.1.gz
./.manifest
./libnvidia-allocator.so.440.44
./libGLESv2.so.2.1.0
./nvidia-persistenced-init.tar.bz2
./libGLESv2_nvidia.so.440.44
./libnvidia-egl-wayland.so.1.1.4
./nvidia-application-profiles-440.44-key-documentation
./libGLX.so.0
./nvidia-drm-outputclass.conf
./libnvidia-fbc.so.440.44
./libglvnd_install_checker/
./libglvnd_install_checker/libEGL_installertest.so.0
./libglvnd_install_checker/check-entrypoint
./libglvnd_install_checker/libGLX_installertest.so.0
./libglvnd_install_checker/check-libgldispatch
./libglvnd_install_checker/check-libglx
./libglvnd_install_checker/check-libglvnd-install.sh
./libglvnd_install_checker/egl_installertest.json
./libglvnd_install_checker/check-libegl
./nvidia-hibernate.service
./libcuda.so.440.44
./nvidia-settings.desktop
./libnvidia-opticalflow.so.440.44
./libnvidia-ptxjitcompiler.so.440.44
./nvidia-bug-report.sh
./nvidia
./nvidia-smi
./libnvidia-glsi.so.440.44
./libOpenGL.so.0
./libGL.so.1.7.0
./nvidia_layers.json
./nvidia-settings.png
./32/
./32/libEGL_nvidia.so.440.44
./32/libnvidia-encode.so.440.44
./32/libGLESv1_CM_nvidia.so.440.44
./32/libnvidia-tls.so.440.44
./32/libnvcuvid.so.440.44
./32/libnvidia-glcore.so.440.44
./32/libnvidia-opencl.so.440.44
./32/libGLESv1_CM.so.1.2.0
./32/libOpenCL.so.1.0.0
./32/libnvidia-ml.so.440.44
./32/libnvidia-eglcore.so.440.44
./32/libEGL.so.1.1.0
./32/libGLdispatch.so.0
./32/libnvidia-glvkspirv.so.440.44
./32/libnvidia-fatbinaryloader.so.440.44
./32/libnvidia-ifr.so.440.44
./32/libnvidia-compiler.so.440.44
./32/libGL.la
./32/libnvidia-allocator.so.440.44
./32/libGLESv2.so.2.1.0
./32/libGLESv2_nvidia.so.440.44
./32/libGLX.so.0
./32/libnvidia-fbc.so.440.44
./32/libglvnd_install_checker/
./32/libglvnd_install_checker/libEGL_installertest.so.0
./32/libglvnd_install_checker/check-entrypoint
./32/libglvnd_install_checker/libGLX_installertest.so.0
./32/libglvnd_install_checker/check-libgldispatch
./32/libglvnd_install_checker/check-libglx
./32/libglvnd_install_checker/check-libglvnd-install.sh
./32/libglvnd_install_checker/egl_installertest.json
./32/libglvnd_install_checker/check-libegl
./32/libcuda.so.440.44
./32/libnvidia-opticalflow.so.440.44
./32/libnvidia-ptxjitcompiler.so.440.44
./32/libnvidia-glsi.so.440.44
./32/libOpenGL.so.0
./32/libGL.so.1.7.0
./32/libvdpau_nvidia.so.440.44
./32/libGLX_nvidia.so.440.44
./nvidia-xconfig.1.gz
./nvidia-smi.1.gz
./libglxserver_nvidia.so.440.44
tests/memory_mgmt_test.py ................F.......                       [ 26%]
./nvidia-suspend.service
./nvidia-installer.1.gz
./html/
./html/powermanagement.html
./html/selectdriver.html
./html/displaydevicenames.html
./html/xconfigoptions.html
./html/dpi.html
./html/nvidia-smi.html
./html/editxconfig.html
./html/optimus.html
./html/egpu.html
./html/appendices.html
./html/openglenvvariables.html
./html/programmingmodes.html
./html/knownissues.html
./html/xrandrextension.html
./html/nvidia-debugdump.html
./html/installedcomponents.html
./html/sli.html
./html/randr14.html
./html/supportedchips.html
./html/minimumrequirements.html
./html/nvidia-ml.html
./html/configmultxscreens.html
./html/nvidiasettings.html
./html/introduction.html
./html/primerenderoffload.html
./html/installationandconfiguration.html
./html/i2c.html
./html/profiles.html
./html/depth30.html
./html/kms.html
./html/vdpausupport.html
./html/flippingubb.html
./html/xineramaglx.html
./html/commonproblems.html
./html/addressingcapabilities.html
./html/glxsupport.html
./html/configlaptop.html
./html/faq.html
./html/procinterface.html
./html/dynamicpowermanagement.html
./html/gpunames.html
./html/installdriver.html
./html/newusertips.html
./html/configtwinview.html
./html/dma_issues.html
./html/audiosupport.html
./html/xcompositeextension.html
./html/framelock.html
./html/index.html
./html/addtlresources.html
./html/acknowledgements.html
./html/nvidia-persistenced.html
./html/retpoline.html
./nvidia-installer
./nvidia_drv.so
./libvdpau_nvidia.so.440.44
./libGLX_nvidia.so.440.44
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1575779922 of file ./nvidia-bug-report.sh
patching sources
tests/multi_memory_mgmt_test.py ..F                                      [ 27%]
tests/multi_option_constants_test.py ......                              [ 29%]
configuring
no configure script, doing nothing
building
Building linux driver against kernel: /nix/store/477n07yh45yl6jgq5f5lnvpcqfn414ix-linux-4.19.96-dev
make[1]: Entering directory '/nix/store/477n07yh45yl6jgq5f5lnvpcqfn414ix-linux-4.19.96-dev/lib/modules/4.19.96/source'
make[2]: Entering directory '/nix/store/477n07yh45yl6jgq5f5lnvpcqfn414ix-linux-4.19.96-dev/lib/modules/4.19.96/build'
tests/multi_socket_select_test.py .                                      [ 29%]
tests/multi_socket_test.py .                                             [ 29%]
tests/multi_test.py ............                                         [ 32%]
tests/multi_timer_test.py .                                              [ 33%]
tests/open_socket_cb_test.py .......                                     [ 35%]
tests/option_constants_test.py .......................................s. [ 45%]
.........................................                                [ 56%]
tests/pause_test.py ..                                                   [ 57%]
tests/perform_test.py ....s..                                            [ 58%]
tests/post_test.py ............                                          [ 62%]
tests/protocol_constants_test.py ....                                    [ 63%]
tests/read_cb_test.py .......                                            [ 65%]
tests/readdata_test.py ...............                                   [ 68%]
tests/relative_url_test.py .                                             [ 69%]
tests/reload_test.py .                                                   [ 69%]
tests/reset_test.py .                                                    [ 69%]
tests/resolve_test.py .                                                  [ 70%]
tests/seek_cb_constants_test.py ...                                      [ 70%]
tests/seek_cb_test.py s                                                  [ 71%]
  SYMLINK /build/kernel/nvidia/nv-kernel.o
  SYMLINK /build/kernel/nvidia-modeset/nv-modeset-kernel.o
 CONFTEST: hash__remap_4k_pfn
 CONFTEST: set_pages_uc
 CONFTEST: list_is_first
 CONFTEST: set_memory_uc
 CONFTEST: set_memory_array_uc
 CONFTEST: acquire_console_sem
 CONFTEST: console_lock
 CONFTEST: ioremap_cache
 CONFTEST: ioremap_wc
 CONFTEST: acpi_walk_namespace
 CONFTEST: sg_alloc_table
 CONFTEST: pci_get_domain_bus_and_slot
 CONFTEST: get_num_physpages
 CONFTEST: efi_enabled
 CONFTEST: pde_data
 CONFTEST: proc_remove
 CONFTEST: pm_vt_switch_required
 CONFTEST: xen_ioemu_inject_msi
 CONFTEST: phys_to_dma
 CONFTEST: get_dma_ops
 CONFTEST: write_cr4
 CONFTEST: of_get_property
 CONFTEST: of_find_node_by_phandle
 CONFTEST: of_node_to_nid
 CONFTEST: pnv_pci_get_npu_dev
 CONFTEST: of_get_ibm_chip_id
 CONFTEST: node_end_pfn
 CONFTEST: pci_bus_address
 CONFTEST: pci_stop_and_remove_bus_device
 CONFTEST: pci_remove_bus_device
 CONFTEST: register_cpu_notifier
 CONFTEST: cpuhp_setup_state
 CONFTEST: dma_map_resource
 CONFTEST: backlight_device_register
 CONFTEST: timer_setup
 CONFTEST: pci_enable_msix_range
 CONFTEST: do_gettimeofday
 CONFTEST: kernel_read
 CONFTEST: kernel_write
 CONFTEST: kthread_create_on_node
 CONFTEST: of_find_matching_node
 CONFTEST: dev_is_pci
 CONFTEST: dma_direct_map_resource
 CONFTEST: tegra_get_platform
 CONFTEST: flush_cache_all
 CONFTEST: vmf_insert_pfn
 CONFTEST: address_space_init_once
 CONFTEST: kbasename
 CONFTEST: vzalloc
 CONFTEST: wait_on_bit_lock_argument_count
 CONFTEST: bitmap_clear
 CONFTEST: usleep_range
 CONFTEST: radix_tree_empty
 CONFTEST: radix_tree_replace_slot
 CONFTEST: pnv_npu2_init_context
 CONFTEST: cpumask_of_node
 CONFTEST: drm_dev_unref
 CONFTEST: drm_reinit_primary_mode_group
 CONFTEST: get_user_pages_remote
 CONFTEST: get_user_pages
 CONFTEST: drm_gem_object_lookup
 CONFTEST: drm_atomic_state_ref_counting
 CONFTEST: drm_driver_has_gem_prime_res_obj
 CONFTEST: drm_atomic_helper_connector_dpms
 CONFTEST: drm_connector_funcs_have_mode_in_name
 CONFTEST: drm_framebuffer_get
 CONFTEST: drm_gem_object_get
 CONFTEST: drm_dev_put
 CONFTEST: is_export_symbol_gpl_of_node_to_nid
 CONFTEST: is_export_symbol_present_swiotlb_map_sg_attrs
 CONFTEST: is_export_symbol_present_swiotlb_dma_ops
 CONFTEST: is_export_symbol_present_kthread_create_on_node
 CONFTEST: acpi_op_remove
 CONFTEST: outer_flush_all
 CONFTEST: file_operations
 CONFTEST: file_inode
 CONFTEST: kuid_t
 CONFTEST: dma_ops
 CONFTEST: swiotlb_dma_ops
 CONFTEST: noncoherent_swiotlb_dma_ops
 CONFTEST: vm_fault_has_address
 CONFTEST: backlight_properties_type
 CONFTEST: vm_insert_pfn_prot
 CONFTEST: vmf_insert_pfn_prot
 CONFTEST: vm_ops_fault_removed_vma_arg
 CONFTEST: vmbus_channel_has_ringbuffer_page
 CONFTEST: device_driver_of_match_table
 CONFTEST: device_of_node
 CONFTEST: node_states_n_memory
 CONFTEST: kmem_cache_has_kobj_remove_work
 CONFTEST: sysfs_slab_unlink
 CONFTEST: address_space
 CONFTEST: backing_dev_info
 CONFTEST: mm_context_t
 CONFTEST: vm_fault_t
 CONFTEST: drm_bus_present
 CONFTEST: drm_bus_has_bus_type
 CONFTEST: drm_bus_has_get_irq
 CONFTEST: drm_bus_has_get_name
 CONFTEST: drm_driver_has_legacy_dev_list
 CONFTEST: drm_driver_has_set_busid
 CONFTEST: drm_crtc_state_has_connectors_changed
 CONFTEST: drm_init_function_args
 CONFTEST: drm_helper_mode_fill_fb_struct
 CONFTEST: drm_master_drop_has_from_release_arg
 CONFTEST: drm_driver_unload_has_int_return_type
 CONFTEST: drm_atomic_helper_crtc_destroy_state_has_crtc_arg
 CONFTEST: drm_crtc_helper_funcs_has_atomic_enable
 CONFTEST: drm_mode_object_find_has_file_priv_arg
 CONFTEST: dma_buf_owner
 CONFTEST: drm_connector_list_iter
 CONFTEST: drm_atomic_helper_swap_state_has_stall_arg
 CONFTEST: drm_driver_prime_flag_present
 CONFTEST: dom0_kernel_present
 CONFTEST: nvidia_vgpu_hyperv_available
 CONFTEST: nvidia_vgpu_kvm_build
 CONFTEST: nvidia_grid_build
 CONFTEST: nvidia_grid_csp_build
 CONFTEST: pm_runtime_available
 CONFTEST: drm_available
 CONFTEST: drm_atomic_available
 CONFTEST: is_export_symbol_gpl_refcount_inc
 CONFTEST: is_export_symbol_gpl_refcount_dec_and_test
 CONFTEST: drm_alpha_blending_available
tests/setopt_lifecycle_test.py .                                         [ 71%]
tests/setopt_string_test.py ..                                           [ 71%]
tests/setopt_test.py ..................                                  [ 76%]
tests/setopt_unicode_test.py ...                                         [ 77%]
  CC [M]  /build/kernel/nvidia/nv-frontend.o
  CC [M]  /build/kernel/nvidia/nv.o
  CC [M]  /build/kernel/nvidia/nv-pci.o
  CC [M]  /build/kernel/nvidia/nv-acpi.o
  CC [M]  /build/kernel/nvidia/nv-cray.o
  CC [M]  /build/kernel/nvidia/nv-dma.o
  CC [M]  /build/kernel/nvidia/nv-i2c.o
  CC [M]  /build/kernel/nvidia/nv-mempool.o
tests/setup_test.py ..................                                   [ 82%]
tests/share_test.py .....                                                [ 83%]
tests/sockopt_cb_test.py .......                                         [ 85%]
tests/unset_range_test.py .                                              [ 85%]
tests/user_agent_string_test.py .                                        [ 85%]
tests/version_comparison_test.py .                                       [ 86%]
tests/version_constants_test.py .....................                    [ 91%]
tests/version_test.py ..                                                 [ 92%]
tests/weakref_test.py ...                                                [ 92%]
tests/write_abort_test.py .                                              [ 93%]
tests/write_cb_bogus_test.py ..                                          [ 93%]
tests/write_test.py ...................                                  [ 98%]
tests/write_to_stringio_test.py ..                                       [ 99%]
  CC [M]  /build/kernel/nvidia/nv-mmap.o
  CC [M]  /build/kernel/nvidia/nv-p2p.o
  CC [M]  /build/kernel/nvidia/nv-pat.o
  CC [M]  /build/kernel/nvidia/nv-procfs.o
  CC [M]  /build/kernel/nvidia/nv-usermap.o
  CC [M]  /build/kernel/nvidia/nv-vm.o
  CC [M]  /build/kernel/nvidia/nv-vtophys.o
  CC [M]  /build/kernel/nvidia/os-interface.o
  CC [M]  /build/kernel/nvidia/os-mlock.o
  CC [M]  /build/kernel/nvidia/os-pci.o
  CC [M]  /build/kernel/nvidia/os-registry.o
tests/xferinfo_cb_test.py ...                                            [100%]

=================================== FAILURES ===================================
_________________ MemoryMgmtTest.test_seekfunction_collection __________________

self = <tests.memory_mgmt_test.MemoryMgmtTest testMethod=test_seekfunction_collection>

    def test_seekfunction_collection(self):
>       self.check_callback(pycurl.SEEKFUNCTION)

tests/memory_mgmt_test.py:265:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/util.py:192: in decorated
    return fn(*args, **kwargs)
tests/memory_mgmt_test.py:285: in check_callback
    self.assertTrue(new_object_count in (object_count, object_count-1))
E   AssertionError: False is not true
_______________ MultiMemoryMgmtTest.test_seekfunction_collection _______________

  CC [M]  /build/kernel/nvidia/os-usermap.o
self = <tests.multi_memory_mgmt_test.MultiMemoryMgmtTest testMethod=test_seekfunction_collection>

    def test_seekfunction_collection(self):
>       self.check_callback(pycurl.M_TIMERFUNCTION)

tests/multi_memory_mgmt_test.py:21:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/multi_memory_mgmt_test.py:42: in check_callback
    self.assertTrue(new_object_count in (object_count, object_count-1))
E   AssertionError: False is not true
=============================== warnings summary ===============================
/nix/store/lqj2s1yz6fnammgrganvr60ymn8m7imp-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py:12
  /nix/store/lqj2s1yz6fnammgrganvr60ymn8m7imp-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/importer.py:12: DeprecationWarning: the imp module is deprecated in favour of importlib; see the module's documentation for alternative uses
    from imp import find_module, load_module, acquire_lock, release_lock

tests/setopt_lifecycle_test.py:19
  /build/pycurl-7.43.0.3/tests/setopt_lifecycle_test.py:19: PytestCollectionWarning: cannot collect test class 'TestString' because it has a __new__ constructor (from: tests/setopt_lifecycle_test.py)
    class TestString(str):

tests/memory_mgmt_test.py::MemoryMgmtTest::test_form_bufferptr_memory_leak_gh267
  /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:320: DeprecationWarning: Please use assertTrue instead.
  CC [M]  /build/kernel/nvidia/nv-modeset-interface.o
    self.assert_(after_object_count <= before_object_count + 1000, 'Grew from %d to %d objects' % (before_object_count, after_object_count))

tests/memory_mgmt_test.py::MemoryMgmtTest::test_postfields_unicode_memory_leak_gh252
  /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:300: DeprecationWarning: Please use assertTrue instead.
    self.assert_(after_object_count <= before_object_count + 1000, 'Grew from %d to %d objects' % (before_object_count, after_object_count))

tests/setopt_test.py::SetoptTest::test_set_httpheader_none
  /build/pycurl-7.43.0.3/tests/setopt_test.py:75: DeprecationWarning: Please use assertEqual instead.
    self.assertEquals(util.b('foo'), io.getvalue())

tests/setopt_test.py::SetoptTest::test_set_httpheader_none
  /build/pycurl-7.43.0.3/tests/setopt_test.py:81: DeprecationWarning: Please use assertEqual instead.
    self.assertEquals(util.b(''), io.getvalue())

tests/setopt_test.py::SetoptTest::test_unset_httpheader
  /build/pycurl-7.43.0.3/tests/setopt_test.py:61: DeprecationWarning: Please use assertEqual instead.
    self.assertEquals(util.b('foo'), io.getvalue())

tests/setopt_test.py::SetoptTest::test_unset_httpheader
  /build/pycurl-7.43.0.3/tests/setopt_test.py:67: DeprecationWarning: Please use assertEqual instead.
    self.assertEquals(util.b(''), io.getvalue())

-- Docs: https://docs.pytest.org/en/latest/warnings.html
===Flaky Test Report===

test_cyclic_gc passed 1 out of the required 1 times. Success!
test_debugfunction_collection failed (2 runs remaining out of 3).
        <class 'AssertionError'>
        False is not true
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:256>, <TracebackEntry /build/pycurl-7.43.0.3/tests/util.py:192>, <TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:285>]
test_debugfunction_collection passed 1 out of the required 1 times. Success!
test_form_bufferptr_memory_leak_gh267 passed 1 out of the required 1 times. Success!
test_headerfunction_collection failed (2 runs remaining out of 3).
        <class 'AssertionError'>
        False is not true
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:243>, <TracebackEntry /build/pycurl-7.43.0.3/tests/util.py:192>, <TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:285>]
test_headerfunction_collection failed (1 runs remaining out of 3).
        <class 'AssertionError'>
        False is not true
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:243>, <TracebackEntry /build/pycurl-7.43.0.3/tests/util.py:192>, <TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:285>]
test_headerfunction_collection passed 1 out of the required 1 times. Success!
test_headerfunction_refcounting passed 1 out of the required 1 times. Success!
test_ioctlfunction_collection passed 1 out of the required 1 times. Success!
test_multi_collection passed 1 out of the required 1 times. Success!
test_multi_cycle passed 1 out of the required 1 times. Success!
test_opensocketfunction_collection passed 1 out of the required 1 times. Success!
test_postfields_unicode_memory_leak_gh252 passed 1 out of the required 1 times. Success!
test_progressfunction_collection passed 1 out of the required 1 times. Success!
test_readdata_refcounting passed 1 out of the required 1 times. Success!
test_readfunction_collection failed (2 runs remaining out of 3).
        <class 'AssertionError'>
        False is not true
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:246>, <TracebackEntry /build/pycurl-7.43.0.3/tests/util.py:192>, <TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:285>]
test_readfunction_collection passed 1 out of the required 1 times. Success!
test_readfunction_refcounting passed 1 out of the required 1 times. Success!
test_refcounting_bug_in_reset passed 1 out of the required 1 times. Success!
test_reference_counting passed 1 out of the required 1 times. Success!
test_seekfunction_collection failed (2 runs remaining out of 3).
        <class 'AssertionError'>
        False is not true
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:265>, <TracebackEntry /build/pycurl-7.43.0.3/tests/util.py:192>, <TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:285>]
test_seekfunction_collection failed (1 runs remaining out of 3).
        <class 'AssertionError'>
        False is not true
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:265>, <TracebackEntry /build/pycurl-7.43.0.3/tests/util.py:192>, <TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:285>]
test_seekfunction_collection failed; it passed 0 out of the required 1 times.
        <class 'AssertionError'>
        False is not true
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:265>, <TracebackEntry /build/pycurl-7.43.0.3/tests/util.py:192>, <TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:285>]
test_share_collection passed 1 out of the required 1 times. Success!
test_share_cycle passed 1 out of the required 1 times. Success!
test_writedata_refcounting passed 1 out of the required 1 times. Success!
test_writefunction_collection failed (2 runs remaining out of 3).
        <class 'AssertionError'>
        False is not true
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:240>, <TracebackEntry /build/pycurl-7.43.0.3/tests/util.py:192>, <TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:285>]
test_writefunction_collection passed 1 out of the required 1 times. Success!
test_writefunction_refcounting passed 1 out of the required 1 times. Success!
test_writeheader_refcounting passed 1 out of the required 1 times. Success!
test_xferinfofunction_collection passed 1 out of the required 1 times. Success!
test_curl_ref passed 1 out of the required 1 times. Success!
test_opensocketfunction_collection failed (2 runs remaining out of 3).
        <class 'AssertionError'>
        False is not true
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/multi_memory_mgmt_test.py:18>, <TracebackEntry /build/pycurl-7.43.0.3/tests/multi_memory_mgmt_test.py:42>]
test_opensocketfunction_collection passed 1 out of the required 1 times. Success!
test_seekfunction_collection failed (2 runs remaining out of 3).
        <class 'AssertionError'>
        False is not true
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/multi_memory_mgmt_test.py:21>, <TracebackEntry /build/pycurl-7.43.0.3/tests/multi_memory_mgmt_test.py:42>]
test_seekfunction_collection failed (1 runs remaining out of 3).
        <class 'AssertionError'>
        False is not true
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/multi_memory_mgmt_test.py:21>, <TracebackEntry /build/pycurl-7.43.0.3/tests/multi_memory_mgmt_test.py:42>]
test_seekfunction_collection failed; it passed 0 out of the required 1 times.
        <class 'AssertionError'>
        False is not true
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/multi_memory_mgmt_test.py:21>, <TracebackEntry /build/pycurl-7.43.0.3/tests/multi_memory_mgmt_test.py:42>]
test_multi_socket_select passed 1 out of the required 1 times. Success!
test_pause_via_call passed 1 out of the required 1 times. Success!
test_pause_via_return passed 1 out of the required 1 times. Success!
test_post_byte_buffer passed 1 out of the required 1 times. Success!
test_post_fields_with_ampersand passed 1 out of the required 1 times. Success!
test_post_file passed 1 out of the required 1 times. Success!
test_post_list_of_list_of_lists passed 1 out of the required 1 times. Success!
test_post_list_of_tuple_of_tuples passed 1 out of the required 1 times. Success!
test_post_multiple_fields passed 1 out of the required 1 times. Success!
test_post_single_field passed 1 out of the required 1 times. Success!
test_post_tuple_of_lists_of_tuples passed 1 out of the required 1 times. Success!
test_post_tuple_of_tuple_of_lists passed 1 out of the required 1 times. Success!
test_post_tuple_of_tuples_of_tuples passed 1 out of the required 1 times. Success!
test_post_unicode_buffer passed 1 out of the required 1 times. Success!
test_post_with_null_byte passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
===== 2 failed, 371 passed, 7 skipped, 9 deselected, 8 warnings in 31.00s ======
  CC [M]  /build/kernel/nvidia/nv-pci-table.o
  CC [M]  /build/kernel/nvidia/nv-kthread-q.o
part1part2
builder for '/nix/store/slqark5awh1nfi1xh2qj0nbz2fijf94y-python3.7-pycurl-7.43.0.3.drv' failed with exit code 1
cannot build derivation '/nix/store/1ykcwhcxpd03gsld7jhmdj1b7rfymng3-system-config-printer-1.5.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qq3y2c2py0ny8bhc1p4019w6fwpx83zk-dbus-1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4589rg1cgr5zjgaf53dy56g5id9zk7ai-hwdb.bin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wxv30nhsz8s8y0hxjrnpv3s68zcndq8m-system-generators.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2w0i01ni3rfxlyg9zcfksgvs4p2csykm-system-shutdown.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lhsswyckfdh0b5fznnsvcwngi07w69x2-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x37rzqx3sr9bjx9jjdpi9pvqbxrqik6l-udev-rules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x1kwd6gq6wjlcd0sfz3d2h3cvgzlzv3s-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kvxfmnwpyd5b4kcg37arjvpin35qvf13-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rgw15fzmzrdd56flp6gpdncpxri990la-nixos-system-noah-laptop-20.03pre209690.c438ce12a85.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rgw15fzmzrdd56flp6gpdncpxri990la-nixos-system-noah-laptop-20.03pre209690.c438ce12a85.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. Use the `nixos https://nixos.org/channels/nixos-unstable` channel.
2. Have to following `configuration.nix`:
```
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "noah-laptop"; # Define your hostname.
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;
  services.xserver.videoDrivers = [ "intel" "nvidia" ]; # TODO finish config
  hardware.nvidia.optimus_prime.enable = true;
  hardware.nvidia.optimus_prime.nvidiaBusId = "PCI:01:00.0";
  hardware.nvidia.optimus_prime.intelBusId = "PCI:00:02.0";

  # The global useDHCP flag is deprecated, therefore explicitly set to false here.
  # Per-interface useDHCP will be mandatory in the future, so this generated config
  # replicates the default behaviour.
  networking.useDHCP = false;
  networking.interfaces.eno1.useDHCP = true;
  networking.interfaces.wlo1.useDHCP = true;

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "en_US.UTF-8";
    supportedLocales = [ "en_US.UTF-8/UTF-8" "nl_NL.UTF-8/UTF-8" "nl_NL/ISO-8859-1" ];
  };

  # Set your time zone.
  time.timeZone = "Europe/Amsterdam";

  environment.variables = {
    EDITOR = "vim";
    VISUAL = "vim";
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    okular gwenview # PDF and image viewer
    fd ripgrep # Better alternatives to find and grep -r
    fzf # Command-line fuzzy finder
    firefox # Best browser
    vim # Best editor
    htop killall # Because we are mere mortals
    xcape # Binds Super_L to Escape if pressed on it's own. Run ~/bin/capslock-escape.

    gitAndTools.gitFull # Amaing data model, awkward implementation.
    man-pages # C documenation
  ];

  nixpkgs.config = {
    allowUnfree = true;
    firefox.enablePlasmaBrowserIntegration = true;
  };

  programs.zsh = {
    enable = true;
    syntaxHighlighting.enable = true;
    ohMyZsh = {
      enable = true;
      theme = "robbyrussell";
    };
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  programs.mtr.enable = true;
  programs.gnupg.agent = { enable = true; enableSSHSupport = true; };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound.
  sound.enable = true;
  hardware.pulseaudio = {
    enable = true;

    # Required for bluetooth audio.
    package = pkgs.pulseaudioFull;
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.layout = "us";
  # services.xserver.xkbOptions = "eurosign:e";

  # Enable touchpad support.
  services.xserver.libinput.enable = true;

  virtualisation.docker.enable = true;

  # Enable the KDE Desktop Environment.
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
  services.xserver.windowManager.i3 = {
    enable = true;
    package = pkgs.i3-gaps;
    extraPackages = with pkgs; [
      dmenu #application launcher most people use
      i3status # gives you the default i3 status bar
      i3lock #default i3 screen locker
      picom
      feh
      termite
    ];
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.cyborg = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
  };

  nix.trustedUsers = [ "root" "@wheel" ];
  # This value determines the NixOS release with which your system is to be
  # compatible, in order to avoid breaking some software such as database
  # servers. You should change this only after NixOS release notes say you
  # should.
  system.stateVersion = "19.09"; # Did you read the comment?

}
```
3. build the configuration

**Expected behavior**
The configuration should build as it did build before I updated

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.95, NixOS, 20.03pre209250.7184df6beb8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(cyborg): `""`
 - channels(root): `"nixos-20.03pre209690.c438ce12a85"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78030
