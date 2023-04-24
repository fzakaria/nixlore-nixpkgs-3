From: "akaihola" <akaihola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing VirtualBox from unstable
Date: Mon, 24 Apr 2023 07:58:26 +0000
Message-ID: <35440.c1519571252@nixpkgs.nixlore.dev>
In-Reply-To: <35440@nixpkgs.nixlore.dev>
References: <35440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35440#issuecomment-1519571252
X-GitHub-Login: akaihola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried @matthewbauer's solution above.

On NixOS 22.11, the `inherit (config.boot) kernel` line causes:
```nix
error: anonymous function at /nix/store/6hpsyv0zfbsxlifa9zk21py1vray13bn-source/pkgs/applications/virtualization/virtualbox/default.nix:1:1
       called with unexpected argument 'kernel'

       at /nix/store/6hpsyv0zfbsxlifa9zk21py1vray13bn-source/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|
```

Also, I guess `enableExtensionPack` has moved:
```nix
trace: warning: 'nixpkgs.virtualbox.enableExtensionPack' has no effect, please use 'virtualisation.virtualbox.host.enableExtensionPack'
```
