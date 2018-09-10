From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why testing kernel always get compiled??? I don't need it.
Date: Mon, 10 Sep 2018 08:30:10 +0000
Message-ID: <46466.c419830867@nixpkgs.nixlore.dev>
In-Reply-To: <46466@nixpkgs.nixlore.dev>
References: <46466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46466#issuecomment-419830867
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In your config set
`  boot.kernelPackages = pkgs.linuxPackagesFor pkgs.my_kernel;`
where my_kernel can be defined as for instance.
```
  my_lenovo_kernel = prev.linux_mptcp.override({
    ignoreConfigErrors=true;

    # I don't really care here if openvswitch is as a module or not
    extraConfig = bpfConfig + net9pConfig + ''
      OPENVSWITCH m
    '' ;
  });
```
The online nixos manual isn't too helpeful but the one in nixpkgs is a bit better: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/configuration/linux-kernel.xml
