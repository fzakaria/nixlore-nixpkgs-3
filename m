From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: init at 1.0.0
Date: Sun, 01 Mar 2020 17:20:22 +0000
Message-ID: <75507.c593121071@nixpkgs.nixlore.dev>
In-Reply-To: <75507@nixpkgs.nixlore.dev>
References: <75507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75507#issuecomment-593121071
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running using an updated version on x86_64 for a bit now, no difficulties but still impure (and only pulling one arch):
```
    pname = "k3s";
    version = "1.17.2+k3s1";
  
    src =  fetchurl {
      url = "https://github.com/rancher/k3s/releases/download/v${version}/k3s";
      sha256 = "0zxkw7daq3v8j2x7dwxadc1rjxy2d2sn63acpfakpwx874kxrdrv";
    };
  
    preferLocalBuild = true;
    dontUnpack = true;
    installPhase = "install -Dm755 $src $out/bin/k3s";
```

Can we get this PR either updated & merged, or merged & update in a separate PR?
