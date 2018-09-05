From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: default governor configuration with TLP is incorrect
Date: Wed, 05 Sep 2018 07:10:55 +0000
Message-ID: <46048.c418623587@nixpkgs.nixlore.dev>
In-Reply-To: <46048@nixpkgs.nixlore.dev>
References: <46048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46048#issuecomment-418623587
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, odd.  We use the  `/etc/defaut/tlp` file from the upstream package. So this seems
to be an upstream issue then.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/tlp.nix#L16-L24

Note that you can use the `extraConfig` option to enable it anyway:
```
       services.tlp.extraConfig
           Additional configuration variables for TLP

           Type: string

           Default: ""

           Declared by:
               <nixpkgs/nixos/modules/services/hardware/tlp.nix>

```
