From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add amdapp-sdk, amdadl-sdk and cgminer
Date: Fri, 10 May 2013 23:59:17 +0000
Message-ID: <452.c17750380@nixpkgs.nixlore.dev>
In-Reply-To: <452@nixpkgs.nixlore.dev>
References: <452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452#issuecomment-17750380
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, if you will try mining for real take a look at https://github.com/offlinehacker/miner.litecoin.si/blob/master/miner.nix (at the end of the file), because you have to export some environment variables.

More precisely:

```
system.activationScripts.drifix = ''
    # Create the required /usr/lib/dri/fglrx_dri.so;
    mkdir -p /usr/lib/dri
    ln -fs /run/opengl-driver/lib/fglrx_dri.so /usr/lib/dri/fglrx_dri.so
  '';

shellInit = ''
  export DISPLAY=:0
  export GPU_MAX_ALLOC_PERCENT=100
  export GPU_USE_SYNC_OBJECTS=1
'';

etc.opencl = {
  source = "${pkgs.amdappsdk}/etc/OpenCL";
  target = "OpenCL";
};
```
