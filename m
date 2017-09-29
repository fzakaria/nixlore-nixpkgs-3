From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [17.09] bcc tools segfault
Date: Fri, 29 Sep 2017 15:58:00 +0000
Message-ID: <29913.c333166326@nixpkgs.nixlore.dev>
In-Reply-To: <29913@nixpkgs.nixlore.dev>
References: <29913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29913#issuecomment-333166326
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise install bcc without updating by adding these changes to your `configuration.nix`:
```
    environment.systemPackages = [ config.boot.kernelPackages.bcc ];
    boot.extraModulePackages = [ config.boot.kernelPackages.bcc ];
```

@globin @Mic92 Maybe [sysdig](https://github.com/NixOS/nixpkgs/commit/55720626744d8123a48760c867f8c19205f1567b) and [bcc](https://github.com/NixOS/nixpkgs/commit/44b6a1509daf214d292dadafaedf8fea994c12a5) modules should be included in the 17.09 release?
