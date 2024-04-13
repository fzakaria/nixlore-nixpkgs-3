From: "madorian" <madorian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcec fails to communicate via HDMI-CEC on Raspberry Pi 3B
Date: Sat, 13 Apr 2024 12:44:28 +0000
Message-ID: <88299.c2053636702@nixpkgs.nixlore.dev>
In-Reply-To: <88299@nixpkgs.nixlore.dev>
References: <88299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88299#issuecomment-2053636702
X-GitHub-Login: madorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still seeing this on Pi 4. 

I have this override. 

```
  nixpkgs.overlays = [
    (self: super: {
      libcec = super.libcec.override { inherit (self) libraspberrypi; };
    }
    )
  ];

```

, but I'm still getting: 

```
$ echo 'scan' | cec-client -s -d 1
autodetect FAILED
```

```
libCEC version: 6.0.2,  compiled on 1980-01-01 00:00:00 by nixbld on Linux 6.1.62 (aarch64), features: P8_USB, DRM, P8_detect
```
