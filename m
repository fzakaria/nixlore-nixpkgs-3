From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe vboxsf breaks boot
Date: Fri, 22 Mar 2019 15:36:20 +0000
Message-ID: <58127.c475668077@nixpkgs.nixlore.dev>
In-Reply-To: <58127@nixpkgs.nixlore.dev>
References: <58127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58127#issuecomment-475668077
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying the following now:

```
  boot.kernelPatches = [
    {
      name = "vbox-virt-conflict-config";
      patch = null;
      extraConfig = ''
        VBOXGUEST n
      '';
    }
  ];
```
