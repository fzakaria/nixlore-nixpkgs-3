From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about kernel features dependencies
Date: Wed, 13 Feb 2019 09:12:55 +0000
Message-ID: <41103.c463119193@nixpkgs.nixlore.dev>
In-Reply-To: <41103@nixpkgs.nixlore.dev>
References: <41103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41103#issuecomment-463119193
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that structured kernel config is available upstream, we can decide on an API. Some random thoughts:

Current mechanisms are just checks but I propose to add an option that proactively enforces kernel options.
(A drawback is that custom kernel configurations invalidate the cache, well it's already the case for me).

```
    system.requiredKernelConfig = with config.lib.kernelConfig; [
      (isYes "SERIAL_8250_CONSOLE")
      (isYes "SERIAL_8250")
    ];
```


system.requiredKernelConfig is used in
- minimal-kernel.nix:
`    (map (builtins.getAttr "configLine") config.system.requiredKernelConfig))`

- and in nixos/modules/system/boot/kernel.nix|
```
    # nixpkgs kernels are assumed to have all required features
    assertions = if config.boot.kernelPackages.kernel ? features then [] else
      let cfg = config.boot.kernelPackages.kernel.config; in map (attrs:
        { assertion = attrs.assertion cfg; inherit (attrs) message; }
      ) config.system.requiredKernelConfig;
```

I would like to update these configs with structured kernel configs (see a bit later on how to use it). 

I would like packages to be able to communicate their configuration/needs, for instance installing openvswitch should turn on CONFIG_OPENVSWITCH. This should be done independently of the nixos modules as some packages can be installed without modules/overriden etc. Like mininet requires the kernel to support namespaces.` meta.kernel.requiredConfig = [ NET_NS ]` etc.
Now I wonder how to pass on those dependencies to the kernel configuration. Should the kernel depend on all packages and check for their config requirements ? 

~~At this point, it should be ok to add a `boot.kernel.structuredConfig` setting.~~ (already exists: system.requiredKernelConfig).
