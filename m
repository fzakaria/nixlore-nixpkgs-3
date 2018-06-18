From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-hardkernel: Init at 4.14.47-139
Date: Mon, 18 Jun 2018 07:23:45 +0000
Message-ID: <41782.rc195982898@nixpkgs.nixlore.dev>
In-Reply-To: <41782.rc195743339@nixpkgs.nixlore.dev>
References: <41782@nixpkgs.nixlore.dev> <41782.rc195743339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41782#discussion_r195982898
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix b/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +  # modDirVersion needs to be x.y.z.
> +  modDirVersion = "4.14.47";
> +
> +  # branchVersion needs to be x.y. 
> +  extraMeta.branch = "4.14";
> +
> +  src = fetchurl {

Uhh, sorry about this, can you help me? I've changed it to
```
  src = fetchFromGitHub {
    owner = "hardkernel";
    repo = "linux";
    rev = version;
    sha256 = "1nxgd29y9wmifm11pjcdpd2y293p0dgi0x5ycis55miy97n0f5zy";
  };
```
which, as far as I can tell, is roughly the right way to do things. (The hash is wrong, but I was going to try to build it and then fix up the hash when it complained about it.)

However, I get the result that, when I run `nixos-rebuild`, I get:
```
these derivations will be built:
  /nix/store/5jcd3rxy9xmql16vvrx8vspinibqxmn2-source.drv
  /nix/store/hq0l73vjjy7py4g7cwrbd79mzzfnqvva-linux-config-4.14.47-139.drv
  /nix/store/kxwdk2f2lks3cannzqsw1iv634c75b8f-linux-4.14.47-139.drv
  /nix/store/phx3p9afjlkr1sl3pd194m4iq9j5n3q1-kernel-modules.drv
  /nix/store/sas9zlmpw0msri87mzx9qg1x9mh4vb3w-firmware.drv
  /nix/store/fa9dm9bbilinl9zkpw83yshvgrpsh7sz-kernel-modules-shrunk.drv
  /nix/store/02360f07416jlzgpkfqbn76zmrpl63z0-stage-1-init.sh.drv
  /nix/store/gigx079yqhiam6m9w7mxqkk1imwy2zwg-etc-nixos.conf.drv
  /nix/store/ic84x39phcwxxk439awdns9bymfyi05w-etc.drv
  /nix/store/lp5hwcwfks7f7iv5mfnjb9dhkswzl6kf-initrd.drv
  /nix/store/kaibkzq676y6alxs2nxwwmiwd3d9nncb-nixos-system-gospel-18.09.git.d6422c6.drv
building '/nix/store/5jcd3rxy9xmql16vvrx8vspinibqxmn2-source.drv'...

trying https://github.com/hardkernel/linux/archive/4.14.47-139.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   129    0   129    0     0    390      0 --:--:-- --:--:-- --:--:--   390
```
at which point, it hangs forever. No error. That tar.gz path itself is fine:
```
# wget https://github.com/hardkernel/linux/archive/4.14.47-139.tar.gz
[successful noises]
```
works fine. However, I'm not sure if this is relevant, but:
```
# curl https://github.com/hardkernel/linux/archive/4.14.47-139.tar.gz
<html><body>You are being <a href="https://codeload.github.com/hardkernel/linux/tar.gz/4.14.47-139">redirected</a>.</body></html>
```
Anyway, I expect am making an obvious mistake! Any idea?
