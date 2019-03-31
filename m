From: "sballert" <sballert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grpc does not produce shared libraries
Date: Sun, 31 Mar 2019 17:06:00 +0000
Message-ID: <58375.c478359446@nixpkgs.nixlore.dev>
In-Reply-To: <58375@nixpkgs.nixlore.dev>
References: <58375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58375#issuecomment-478359446
X-GitHub-Login: sballert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could fix it for me. 

The build creates a `grpc_cpp_plugin` executable, which is linked to `libgrpc_plugin_support.so`. This executable gets then used by protbuf as a plugin to build other stuff. 

If it gets statically linked, everythings works. 

But as I try to build it dynamically, it doesn't find the library when protbuf gets executed with the plugin. So I add a `preBuild` hook to set the `LD_LIBRARY_PATH`. 

```
  preBuild = ''
    export LD_LIBRARY_PATH=$(pwd):$LD_LIBRARY_PATH
  '';
```

Maybe there is a better solution, but this works for me.
