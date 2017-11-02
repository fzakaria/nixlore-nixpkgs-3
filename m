From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asymptote runtime problem in "three" module
Date: Thu, 02 Nov 2017 16:50:49 +0000
Message-ID: <31097.c341486077@nixpkgs.nixlore.dev>
In-Reply-To: <31097@nixpkgs.nixlore.dev>
References: <31097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31097#issuecomment-341486077
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

> Does ls -l /run/opengl-driver/lib really point to *nvidia-libs*?

    ls -l /run/opengl-driver/lib
    /run/opengl-driver/lib -> /nix/store/hk7vdj5bi2v00f4xcpjyfn5hz4812jgd-nvidia-libs/lib

@7c6f434c 

> Actually, what happens if you run nix-shell --pure -p asymptote --run "LD_PRELOAD=/run/opengl-drive/lib/libGL.so asy -vv test.asy" ?

I tried this and the message about `swrast_dri.so` is gone. `FBConfig` error is still there: [gl-preload.txt](https://github.com/NixOS/nixpkgs/files/1438597/gl-preload.txt)
