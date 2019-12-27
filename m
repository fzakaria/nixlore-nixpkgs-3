From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia GTX 980 "(EE) No devices detected"
Date: Fri, 27 Dec 2019 05:08:41 +0000
Message-ID: <76569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76569
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to start Xorg due to a Nvidia problem on my desktop NixOS machine running the latest NixOS master with the latest kernel package.

The main error in my X log is this:

```
[   719.532] (EE) No devices detected.
[   719.532] (EE) 
Fatal server error:
[   719.532] (EE) no screens found(EE) 
```

I have read many threads from other people having similar issues, most of which seemed to be resolved by enabling both "intel" and "nvidia" graphics drivers, but this did not work for me (maybe not surprising as this is not a laptop and has no Intel GPU.)

Can someone please suggest a way to troubleshoot this?

## Attempts

I have had Xorg running with Nvidia drivers on this same machine using an only slightly different configuration and older NixOS version. However, alas, I have lost the details of this setup.

I have tried using `[ "intel" "nvidia" ]` as Xorg drivers.

I have tried several different recent NixOS releases.

I have tried the latest kernel package and the default kernel package.

## Hardware

This is a Supermicro desktop dual-socket Xeon E5 with a GeForce GTX 980 card in a PCIe x16 slot.

## Configuration and logs

- [X.0.log](https://gist.github.com/lukego/1857d6921222fff787757c11a1a5a728)
- [configuration.nix](https://gist.github.com/433eed569648adc13e9beda0cd0153dc)
- [lsmod](https://gist.github.com/06c709b1be5696a685aa090b8ec9eae0)
- [dmesg | grep -i nvidia](https://gist.github.com/ab7d41c4951ef6c1115e093262a3c5b0)
- [lspci](https://gist.github.com/ff5c5fc21cdb1fb4759033cd5a490923)
- [nvidia-smi](https://gist.github.com/0af0525c470d09d43a803382f124cb4b)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76569
