From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sane module: support overriding config files
Date: Thu, 30 Jan 2020 14:45:32 +0000
Message-ID: <78773.r350876556@nixpkgs.nixlore.dev>
In-Reply-To: <78773@nixpkgs.nixlore.dev>
References: <78773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78773#pullrequestreview-350876556
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with an Epson L355. The `configuration.nix` contains:

``` nix
  hardware.sane = {
    enable = true;
    # https://discourse.nixos.org/t/l355-epson-wifi-scanner/5543/8
    extraBackends = pkgs.lib.singleton (pkgs.writeTextFile {
      name = "epson2.conf";
      text = ''
        net 192.168.0.129
      '';
      destination = "/etc/sane.d/epson2.conf";
    });
  };
```

The output of  `scanimage`:
```
$ scanimage -L
device `v4l:/dev/video0' is a Noname Integrated_Webcam_HD: Integrate virtual device
device `epson2:net:192.168.0.129' is a Epson PID 08A8 flatbed scanner
```

Reviewed-by: romildo <romildo@users.noreply.github.com>
