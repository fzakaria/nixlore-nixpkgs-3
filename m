From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg: can't find any frei0r's filters
Date: Fri, 21 Jul 2017 22:05:31 +0000
Message-ID: <27555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27555
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using `frei0r` filters, `ffmpeg` look for them in `/usr/local/lib` and co. Instead it should look for it in `/nix/store/qmzry5qzhg31yvrcl4gcnpnwn142p1wb-frei0r-plugins-1.4/lib/frei0r-1` for example.

Setting the environment variable `FREI0R_PATH` can work around that issue: `export FREI0R_PATH=/nix/store/qmzry5qzhg31yvrcl4gcnpnwn142p1wb-frei0r-plugins-1.4/lib/frei0r-1`. But it would be nice to have it work out of the box.

## Steps to reproduce
``` shell
nix-shell -p xorg.xdpyinfo ffmpeg-full frei0r
TEMP_FILE=`mktemp --suffix '.png'`
RESOLUTION=`xdpyinfo | awk '/dimensions/{print $2}'`
ffmpeg -loglevel debug -y -s "${RESOLUTION}" -f x11grab -i "${DISPLAY}" -vframes 1 -vf 'frei0r=pixeliz0r:0.02|0.02' "${TEMP_FILE}"
```
Result:
```
ffmpeg version 3.2.2 Copyright (c) 2000-2016 the FFmpeg developers
  built with gcc 5.4.0 (GCC)
  configuration: --disable-static --prefix=/nix/store/fgqcv6443m0773wpla1p1npfm7lhwq98-ffmpeg-full-3.2.2 --enable-gpl --enable-version3 --disable-nonfree --enable-shared --disable-static --enable-pic --disable-small --enable-runtime-cpudetect --enable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --disable-memalign-hack --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --enable-ffmpeg --enable-ffplay --enable-ffprobe --enable-ffserver --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avresample --enable-avutil --enable-postproc --enable-swresample --enable-swscale --enable-doc --disable-htmlpages --enable-manpages --disable-podpages --disable-txtpages --enable-bzlib --enable-libcelt --disable-libfdk-aac --disable-libflite --enable-fontconfig --enable-libfreetype --enable-frei0r --enable-libfribidi --enable-libgme --enable-gnutls --enable-libgsm --enable-ladspa --enable-libmp3lame --enable-libass --enable-libbluray --enable-libbs2b --enable-libdc1394 --enable-iconv --enable-libmodplug --enable-libopus --enable-libssh --enable-libtheora --enable-libv4l2 --enable-vaapi --enable-vdpau --enable-libvorbis --enable-libvpx --enable-libwebp --enable-xlib --enable-libxcb --enable-libxcb-shm --enable-libxcb-xfixes --enable-libxcb-shape --enable-lzma --disable-nvenc --enable-openal --disable-opengl --enable-libopenjpeg --disable-openssl --enable-libpulse --enable-librtmp --enable-libsmbclient --enable-sdl2 --enable-libsoxr --enable-libspeex --enable-libvidstab --enable-libwavpack --disable-x11grab --enable-libx264 --enable-libx265 --enable-libxavs --enable-libxvid --enable-libzmq --enable-zlib --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping
  libavutil      55. 34.100 / 55. 34.100
  libavcodec     57. 64.101 / 57. 64.101
  libavformat    57. 56.100 / 57. 56.100
  libavdevice    57.  1.100 / 57.  1.100
  libavfilter     6. 65.100 /  6. 65.100
  libavresample   3.  1.  0 /  3.  1.  0
  libswscale      4.  2.100 /  4.  2.100
  libswresample   2.  3.100 /  2.  3.100
  libpostproc    54.  1.100 / 54.  1.100
Splitting the commandline.
Reading option '-loglevel' ... matched as option 'loglevel' (set logging level) with argument 'debug'.
Reading option '-y' ... matched as option 'y' (overwrite output files) with argument '1'.
Reading option '-s' ... matched as option 's' (set frame size (WxH or abbreviation)) with argument '1440x900'.
Reading option '-f' ... matched as option 'f' (force format) with argument 'x11grab'.
Reading option '-i' ... matched as input url with argument ':0'.
Reading option '-vframes' ... matched as option 'vframes' (set the number of video frames to output) with argument '1'.
Reading option '-vf' ... matched as option 'vf' (set video filters) with argument 'frei0r=pixeliz0r:0.02|0.02'.
Reading option '/run/user/3013/tmp.YX9YgWnpJV.png' ... matched as output url.
Finished splitting the commandline.
Parsing a group of options: global .
Applying option loglevel (set logging level) with argument debug.
Applying option y (overwrite output files) with argument 1.
Successfully parsed a group of options.
Parsing a group of options: input url :0.
Applying option s (set frame size (WxH or abbreviation)) with argument 1440x900.
Applying option f (force format) with argument x11grab.
Successfully parsed a group of options.
Opening an input file: :0.
[x11grab @ 0x17b1c00] Probe buffer size limit of 5000000 bytes reached
[x11grab @ 0x17b1c00] Stream #0: not enough frames to estimate rate; consider increasing probesize
Input #0, x11grab, from ':0':
  Duration: N/A, start: 1500674032.518678, bitrate: N/A
    Stream #0:0, 1, 1/1000000: Video: rawvideo, 1 reference frame (BGR[0] / 0x524742), bgr0, 1440x900, 0/1, 29.97 fps, 1000k tbr, 1000k tbn, 1000k tbc
Successfully opened the file.
Parsing a group of options: output url /run/user/3013/tmp.YX9YgWnpJV.png.
Applying option vframes (set the number of video frames to output) with argument 1.
Applying option vf (set video filters) with argument frei0r=pixeliz0r:0.02|0.02.
Successfully parsed a group of options.
Opening an output file: /run/user/3013/tmp.YX9YgWnpJV.png.
Successfully opened the file.
detected 4 logical cores
[Parsed_frei0r_0 @ 0x17bf5a0] compat: called with args=[pixeliz0r:0.02|0.02]
[Parsed_frei0r_0 @ 0x17bf5a0] Setting 'filter_name' to value 'pixeliz0r'
[Parsed_frei0r_0 @ 0x17bf5a0] Setting 'filter_params' to value '0.02|0.02'
[Parsed_frei0r_0 @ 0x17bf5a0] Looking for frei0r effect in '/home/bricewge/.frei0r-1/lib/pixeliz0r.so'.
[Parsed_frei0r_0 @ 0x17bf5a0] Looking for frei0r effect in '/usr/local/lib/frei0r-1/pixeliz0r.so'.
[Parsed_frei0r_0 @ 0x17bf5a0] Looking for frei0r effect in '/usr/lib/frei0r-1/pixeliz0r.so'.
[Parsed_frei0r_0 @ 0x17bf5a0] Looking for frei0r effect in '/usr/local/lib64/frei0r-1/pixeliz0r.so'.
[Parsed_frei0r_0 @ 0x17bf5a0] Looking for frei0r effect in '/usr/lib64/frei0r-1/pixeliz0r.so'.
[Parsed_frei0r_0 @ 0x17bf5a0] Could not find module 'pixeliz0r'.
[AVFilterGraph @ 0x17beee0] Error initializing filter 'frei0r' with args 'pixeliz0r:0.02|0.02'
Error opening filters!
```


## Technical details
* System: 17.03.1556.4d1e1d07f9 (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27555
