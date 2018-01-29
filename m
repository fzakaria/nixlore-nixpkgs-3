From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx NixOS module: generated configuration has many superfluous newlines
Date: Mon, 29 Jan 2018 20:30:38 +0000
Message-ID: <34377.c361376302@nixpkgs.nixlore.dev>
In-Reply-To: <34377@nixpkgs.nixlore.dev>
References: <34377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34377#issuecomment-361376302
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nginx is particularly bad because the expression is quite complicated but this applies to practically every configuration files NixOS generates. Here's some

xorg.conf
```conf

Section "Device"
  Identifier "Device-amdgpu[0]"
  Driver "amdgpu"
  Option "AccelMethod" "glamor"
  Option "DRI"      "3"
Option "TearFree" "true"

  
EndSection

Section "Screen"
  Identifier "Screen-amdgpu[0]"
  Device "Device-amdgpu[0]"
  

  

  

  

EndSection




```

torrc.conf
```
GeoIPv6File /nix/store/d12qh0yn9q3qa7xnbsi0bwva1dcvmmmm-tor-0.3.2.9-geoip/share/tor/geoip6



SOCKSPort 127.0.0.1:9050 IsolateDestAddr
SOCKSPort 127.0.0.1:9063





# Performance
AvoidDiskWrites      1
HardwareAccel        1

```

homeserver.yaml
```



 no_tls: false




 pid_file: "/var/run/matrix-synapse.pid"
 web_client: true

 listeners: [{port: 8448, bind_address: "", type: http,
```

Personally I don't care much about the generated files: I'm not going to read it after I tested the module but It would be a nice improvement. If you try to generate clean files the code usually turns into a mess. A possible solution could be to remove empty lines. Not sure about the broken indentation.
