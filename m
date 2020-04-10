From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brscan4 scanimage segfault
Date: Fri, 10 Apr 2020 14:21:14 +0000
Message-ID: <84819.c612049948@nixpkgs.nixlore.dev>
In-Reply-To: <84819@nixpkgs.nixlore.dev>
References: <84819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84819#issuecomment-612049948
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright that's nice to hear. I'm still curious about this libusb issue you have with brscan4 as I am unable to reproduce.

My config is:

```nix
  hardware.sane = {
    enable = true;
    brscan4.enable = true;

    brscan4.netDevices = {
      livingRoom = { model = "MFC-7860DW"; nodename = "BRW0080927AFBCE"; };
    };
  };

  networking.extraHosts = ''
    192.168.1.2 BRW0080927AFBCE
  '';
```

On my 19.09 setup:

```bash
$ printenv | grep LD_L
LD_LIBRARY_PATH=/nix/store/mz7caxfch1k5g0wxmrnl96shcyk0cmm1-sane-config/lib/sane:/run/opengl-driver/lib

$ scanimage -L
device `brother4:net1;dev0' is a Brother livingRoom MFC-7860DW
device `v4l:/dev/video0' is a Noname UVC Camera (046d:081b) virtual device
```

Is it possible when you perform the `scanimage` the brscan3 is still part of the environment? See the above `LD_LIBRARY_PATH` which is introduced by the `hardware.sane` nixos module. A change in config might require at least a fresh terminal / potentially a session refresh. 

You might verify that fromthe terminal itself:

```bash
$ printenv LD_LIBRARY_PATH | awk -F: '{ print $1 }' | xargs ls -la | grep libsane-br
lrwxrwxrwx 1 root root    88 Dec 31  1969 libsane-brother4.so -> /nix/store/zbfkb1ijqyhlx97j4jg9435fdn969w4l-brscan4-0.4.8-1/lib/sane/libsane-brother4.so
lrwxrwxrwx 1 root root    90 Dec 31  1969 libsane-brother4.so.1 -> /nix/store/zbfkb1ijqyhlx97j4jg9435fdn969w4l-brscan4-0.4.8-1/lib/sane/libsane-brother4.so.1
lrwxrwxrwx 1 root root    94 Dec 31  1969 libsane-brother4.so.1.0.7 -> /nix/store/zbfkb1ijqyhlx97j4jg9435fdn969w4l-brscan4-0.4.8-1/lib/sane/libsane-brother4.so.1.0.7
```
