From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Tue, 31 Mar 2020 17:53:32 +0000
Message-ID: <61253.c606779373@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-606779373
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(TODO: I was lazy here and refer to the head of the PR)
Here are the nix-diffs between the three variants (no override, override, overlay override)
Out of these, only the overlay variant gets past the None error.

override, overlay
```
OVERRIDE="opencv3 = super.opencv3.override { enableFfmpeg = true; };" PKGS="with import (fetchTarball { url = \"https://github.com/NixOS/nixpkgs/tarball/refs/pull/61253/head\"; })"; nix-diff \
  $(nix-instantiate -v -E "$PKGS {}; python37Packages.deeplabcut.override (super: { $OVERRIDE })") \
  $(nix-instantiate -v -E "$PKGS { overlays = [ (self: super: { $OVERRIDE }) ]; }; python37Packages.deeplabcut")
```
```
- /nix/store/g5jzkxzx6q4dqgfyxlxds767z472sdxr-python3.7-deeplabcut-2.1.6.4.drv:{out}
+ /nix/store/ylagcch1f49daw854831il88487bib7c-python3.7-deeplabcut-2.1.6.4.drv:{out}
• The input named `python3.7-imgaug-0.4.0` differs
  - /nix/store/v5vfx3g43sfjcybgcf04mgbzf9lmlshv-python3.7-imgaug-0.4.0.drv:{out}
  + /nix/store/0nn9vnc5cba87an7qbbf5dagwv5ixwg9-python3.7-imgaug-0.4.0.drv:{out}
  • The input named `opencv-3.4.8` differs
    - /nix/store/ac5j9r9nzd52wqbh3y1iflxlsmbh58qs-opencv-3.4.8.drv:{out}
    + /nix/store/d8i4m21v5706pxbmxp6qfp3kql28h13a-opencv-3.4.8.drv:{out}
    • The set of input names do not match:
        + ffmpeg-3.4.7
    • The environments do not match:
        buildInputs=''
            /nix/store/lmny1q17dgbyxkzg7rkxvjqgkj24q1af-zlib-1.2.11-dev /nix/store/7grh15347b79szzqwfk0ja1qak9dzm1q-pcre-8.44-dev /nix/store/08q1n5xv8hr9qxfiyfgaxkdnngrcfdfm-hdf5-1.10.6-dev /nix/store/yh5pih9zx7aykq7jfffwy2g6wjagc8va-glog-0.4.0 /nix/store/srcy8cag5sm6vbhii60nhbqgwri49xab-boost-1.69.0-dev /nix/store/k53m4mzhnlzpnvj0snzpc2qnq5dndb4v-gflags-2.2.2 /nix/store/vgckb5zsjm803zbrclzfy1hyi5srwlys-protobuf-3.7.1 /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6 /nix/store/7k7q4b8g1gvhfbkpl72b52qdv6wm9kja-libjpeg-turbo-2.0.3-dev /nix/store/jdwp5nclvvazsw6bmdacqgx87yyw2g0b-libpng-apng-1.6.37-dev /nix/store/i5sjigrl000i951xc21hzwsmp92vjk3s-libtiff-4.1.0-dev /nix/store/zqiwx1bd8b8yl17rgpjjvlnbzzik1bcm-libwebp-1.0.3 /nix/store/g9x7qaadbgyjgs6vb3bwxx1s2axxj9da-openexr-2.3.0-dev /nix/store/1j2rzl21c339blvwlw4nv5r3q5ffvs9k-ilmbase-2.3.0-dev /nix/store/wb9a7iblphxp5phy93nd50awl8wy6v9w-ffmpeg-3.4.7-dev /nix/store/7617imh40n03kv8vvvm1mfk6jwlw58ab-eigen-3.3.7 /nix/store/3b1bv7py3vagsjxswxz4s0ch2xsd6djy-openblas-0.3.8
        ''
  • The input named `python3.7-imagecorruptions-1.1.0` differs
    - /nix/store/sk6479wjbkf1zha68z00nx89wgjasiww-python3.7-imagecorruptions-1.1.0.drv:{out}
    + /nix/store/i83k954kd23v00wz50km8im6khc0ld4m-python3.7-imagecorruptions-1.1.0.drv:{out}
    • The input named `opencv-3.4.8` differs
      • These two derivations have already been compared
```




none, override
```
OVERRIDE="opencv3 = super.opencv3.override { enableFfmpeg = true; };" PKGS="with import (fetchTarball { url = \"https://github.com/NixOS/nixpkgs/tarball/refs/pull/61253/head\"; })"; nix-diff \
  $(nix-instantiate -v -E "$PKGS {}; python37Packages.deeplabcut") \
  $(nix-instantiate -v -E "$PKGS {}; python37Packages.deeplabcut.override (super: { $OVERRIDE })")
```
```
- /nix/store/3b9qbr06333fp0wkvba6n6ypv89d2qdm-python3.7-deeplabcut-2.1.6.4.drv:{out}
+ /nix/store/g5jzkxzx6q4dqgfyxlxds767z472sdxr-python3.7-deeplabcut-2.1.6.4.drv:{out}
• The input named `opencv-3.4.8` differs
  - /nix/store/ac5j9r9nzd52wqbh3y1iflxlsmbh58qs-opencv-3.4.8.drv:{out}
  + /nix/store/d8i4m21v5706pxbmxp6qfp3kql28h13a-opencv-3.4.8.drv:{out}
  • The set of input names do not match:
      + ffmpeg-3.4.7
  • The environments do not match:
      buildInputs=''
          /nix/store/lmny1q17dgbyxkzg7rkxvjqgkj24q1af-zlib-1.2.11-dev /nix/store/7grh15347b79szzqwfk0ja1qak9dzm1q-pcre-8.44-dev /nix/store/08q1n5xv8hr9qxfiyfgaxkdnngrcfdfm-hdf5-1.10.6-dev /nix/store/yh5pih9zx7aykq7jfffwy2g6wjagc8va-glog-0.4.0 /nix/store/srcy8cag5sm6vbhii60nhbqgwri49xab-boost-1.69.0-dev /nix/store/k53m4mzhnlzpnvj0snzpc2qnq5dndb4v-gflags-2.2.2 /nix/store/vgckb5zsjm803zbrclzfy1hyi5srwlys-protobuf-3.7.1 /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6 /nix/store/7k7q4b8g1gvhfbkpl72b52qdv6wm9kja-libjpeg-turbo-2.0.3-dev /nix/store/jdwp5nclvvazsw6bmdacqgx87yyw2g0b-libpng-apng-1.6.37-dev /nix/store/i5sjigrl000i951xc21hzwsmp92vjk3s-libtiff-4.1.0-dev /nix/store/zqiwx1bd8b8yl17rgpjjvlnbzzik1bcm-libwebp-1.0.3 /nix/store/g9x7qaadbgyjgs6vb3bwxx1s2axxj9da-openexr-2.3.0-dev /nix/store/1j2rzl21c339blvwlw4nv5r3q5ffvs9k-ilmbase-2.3.0-dev /nix/store/wb9a7iblphxp5phy93nd50awl8wy6v9w-ffmpeg-3.4.7-dev /nix/store/7617imh40n03kv8vvvm1mfk6jwlw58ab-eigen-3.3.7 /nix/store/3b1bv7py3vagsjxswxz4s0ch2xsd6djy-openblas-0.3.8
      ''
```



none, overlay
```
OVERRIDE="opencv3 = super.opencv3.override { enableFfmpeg = true; };" PKGS="with import (fetchTarball { url = \"https://github.com/NixOS/nixpkgs/tarball/refs/pull/61253/head\"; })"; nix-diff \
  $(nix-instantiate -v -E "$PKGS {}; python37Packages.deeplabcut") \
  $(nix-instantiate -v -E "$PKGS { overlays = [ (self: super: { $OVERRIDE }) ]; }; python37Packages.deeplabcut")
```
```
- /nix/store/3b9qbr06333fp0wkvba6n6ypv89d2qdm-python3.7-deeplabcut-2.1.6.4.drv:{out}
+ /nix/store/ylagcch1f49daw854831il88487bib7c-python3.7-deeplabcut-2.1.6.4.drv:{out}
• The input named `opencv-3.4.8` differs
  - /nix/store/ac5j9r9nzd52wqbh3y1iflxlsmbh58qs-opencv-3.4.8.drv:{out}
  + /nix/store/d8i4m21v5706pxbmxp6qfp3kql28h13a-opencv-3.4.8.drv:{out}
  • The set of input names do not match:
      + ffmpeg-3.4.7
  • The environments do not match:
      buildInputs=''
          /nix/store/lmny1q17dgbyxkzg7rkxvjqgkj24q1af-zlib-1.2.11-dev /nix/store/7grh15347b79szzqwfk0ja1qak9dzm1q-pcre-8.44-dev /nix/store/08q1n5xv8hr9qxfiyfgaxkdnngrcfdfm-hdf5-1.10.6-dev /nix/store/yh5pih9zx7aykq7jfffwy2g6wjagc8va-glog-0.4.0 /nix/store/srcy8cag5sm6vbhii60nhbqgwri49xab-boost-1.69.0-dev /nix/store/k53m4mzhnlzpnvj0snzpc2qnq5dndb4v-gflags-2.2.2 /nix/store/vgckb5zsjm803zbrclzfy1hyi5srwlys-protobuf-3.7.1 /nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6 /nix/store/7k7q4b8g1gvhfbkpl72b52qdv6wm9kja-libjpeg-turbo-2.0.3-dev /nix/store/jdwp5nclvvazsw6bmdacqgx87yyw2g0b-libpng-apng-1.6.37-dev /nix/store/i5sjigrl000i951xc21hzwsmp92vjk3s-libtiff-4.1.0-dev /nix/store/zqiwx1bd8b8yl17rgpjjvlnbzzik1bcm-libwebp-1.0.3 /nix/store/g9x7qaadbgyjgs6vb3bwxx1s2axxj9da-openexr-2.3.0-dev /nix/store/1j2rzl21c339blvwlw4nv5r3q5ffvs9k-ilmbase-2.3.0-dev /nix/store/wb9a7iblphxp5phy93nd50awl8wy6v9w-ffmpeg-3.4.7-dev /nix/store/7617imh40n03kv8vvvm1mfk6jwlw58ab-eigen-3.3.7 /nix/store/3b1bv7py3vagsjxswxz4s0ch2xsd6djy-openblas-0.3.8
      ''
• The input named `python3.7-imgaug-0.4.0` differs
  - /nix/store/v5vfx3g43sfjcybgcf04mgbzf9lmlshv-python3.7-imgaug-0.4.0.drv:{out}
  + /nix/store/0nn9vnc5cba87an7qbbf5dagwv5ixwg9-python3.7-imgaug-0.4.0.drv:{out}
  • The input named `opencv-3.4.8` differs
    • These two derivations have already been compared
  • The input named `python3.7-imagecorruptions-1.1.0` differs
    - /nix/store/sk6479wjbkf1zha68z00nx89wgjasiww-python3.7-imagecorruptions-1.1.0.drv:{out}
    + /nix/store/i83k954kd23v00wz50km8im6khc0ld4m-python3.7-imagecorruptions-1.1.0.drv:{out}
    • The input named `opencv-3.4.8` differs
      • These two derivations have already been compared
```

I'm confused because even in the none-override diff, the override version's opencv has ffmpeg? (but it's not propagated somewhere?)
