From: "evertedsphere" <evertedsphere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: KMonad
Date: Tue, 07 Apr 2020 04:35:43 +0000
Message-ID: <84550.c610168124@nixpkgs.nixlore.dev>
In-Reply-To: <84550@nixpkgs.nixlore.dev>
References: <84550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84550#issuecomment-610168124
X-GitHub-Login: evertedsphere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think something like this might be required

```nix
{
  boot.kernelModules = [ "uinput" ];
  
  services.udev.extraRules = ''
    KERNEL=="uinput", MODE="0660", GROUP="input", OPTIONS+="static_node=uinput"
  '';
}
```
