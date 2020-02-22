From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-image: add params
Date: Sat, 22 Feb 2020 17:31:36 +0000
Message-ID: <80736.c589979365@nixpkgs.nixlore.dev>
In-Reply-To: <80736@nixpkgs.nixlore.dev>
References: <80736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80736#issuecomment-589979365
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I had a prototype in works. Something like this, for inspiration.

```
nix-repl> let mkBool = k: v: if v then let renderV = if v then "on" else "off";                            
          in if builtins.stringLength k == 1 then ["-${k} ${renderV}"] else ["--${k} ${renderV}"] else [];
          in lib.cli.toGNUCommandLineShell { mkBool = mkBool; } cfg.params                                       
"'--acpi on' '--audio' 'alsa' '--audiocontroller' 'ac97' '--audioout' 'on' '--mouse' 'usbtablet' '--nic1' 'nat' '--nictype1' 'virtio' '--rtcuseutc' 'on' '--usb' 'on' '--usbehci' 'on' '--vram' '32'"
```
