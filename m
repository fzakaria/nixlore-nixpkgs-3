From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg Cannot load libcuda.so.1
Date: Sun, 19 Jan 2020 01:26:02 +0000
Message-ID: <77834.c575955629@nixpkgs.nixlore.dev>
In-Reply-To: <77834@nixpkgs.nixlore.dev>
References: <77834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77834#issuecomment-575955629
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli nvm I reproduced it using `strace -o ffmpeg.txt ffmpeg -f lavfi -i nullsrc -c:v h264_nvenc -gpu list -f null -`. It worked before because it was run in an impure nix-shell and it found libcuda from `~/.conda`.

```
openat(AT_FDCWD, "/nix/store/m7s79nz19n92s0xb3y2h89rs992nmxgy-systemd-243.3-lib/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nlqa5imjflsdigdwdpc37f0xjzl6iy8c-fontconfig-2.12.6-lib/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/3dkxqw4r625xqli01xms8k5v2z8k0jri-ffmpeg-full-4.2.1/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/vsvs3c8im9x5ypm9pywxx2i7n56fvspc-libvpx-1.7.0/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fh06q7mzlvjjmvxmw3fy21knwfgirv61-libwebp-1.0.3/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qn1mi06vw2li6d2lpmjyncwipi7vbflj-dav1d-0.5.2/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ylpi31dwsgm9c9rndp0j5b4na749d97z-zlib-1.2.11/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/7ia9l74y521b1gbzqmw7jyshi0kzmnjn-openjpeg-2.3.1/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nxrvxj72piv71w9mvqwx2zg0kb84f8q8-libopus-1.3.1/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/3r2a36z89bblni4pmcja2ds9bxdla0zv-speex-1.2.0/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mwl3w3lv8y6ghysnsq762xwxn5cnrsfg-libvorbis-1.3.6/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/8jqx1k60gzcpa1d3nx1z5i8fwp374bag-x264-20190517-2245-lib/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/111nfy1k696sb0czjn1grvp33xbr0j98-x265-3.2/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/qlxras2nqmnm62z7078246b0v74fyx4d-libva-2.5.0/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5vkls3ragpxwicb6d5jyhhg8d7d6xd32-intel-media-sdk-19.3.1/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fa8dnypsji2k6nzbmki70mz81rxv7vfn-celt-0.11.3/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ivf7kv7hp657xnl10ja2mv3a5b33yyd9-gsm-1.0.18/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fhm00v7lbikqj216r2z5sl5ac0910x6n-lame-3.100-lib/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/p13vbx1nk26f9j77sfsrzrmzv83kdrdh-libtheora-1.1.1/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6bz6zqhsbbgcjdxps792a3754ql4hhq4-xz-5.2.4/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/071s0bq4376g7g9qs3r06ryqjbalb7xb-opencore-amr-0.1.5/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mn459kyziiyhmisg64q2xls9s87kiwad-vo-amrwbenc-0.1.3/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/6kxnxyx8g2f6gyy1s63al5vmb67ryklj-wavpack-5.1.0/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/0570iisrg8d587980a4fmba3x8gpj75d-xavs-55/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/i1r1n3s3ns4f4wwxc8w1r69fnxxngjd5-xvidcore-1.3.5/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/xhpwab5kavygbr1fswawmdyqvmn3wa4i-glibc-2.27/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/xhpwab5kavygbr1fswawmdyqvmn3wa4i-glibc-2.27/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

[full output](https://gist.github.com/tbenst/60b4396ab2ebec139265af53fe9414a7)
