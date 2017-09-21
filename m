From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] linuxkit-builder
Date: Thu, 21 Sep 2017 06:10:20 +0000
Message-ID: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[My team](https://marketplace.atlassian.com/) has recently shipped all of our production systems using Docker via nixpkg's dockerTools. There's a few people on the team who also use NixOS but most of my team uses macOS. Last week Atlassian had me spend some time on this project to allow my team to easily build our production systems from their macOS systems.

## Easy Linux remote builder for macOS

Running `linuxkit-builder` will start up a small LinuxKit VM. Using LinuxKit has a few benefits over things like QEMU:

1. HyperKit uses Hypervisor.framework, for hardware accelerated virtualisation
2. VPNKit, which supports networking without any privileges, additional network devices or IP addresses

The new multi-user support on Darwin makes things a bit tricky because nix-daemon needs to have environment variables configured if we want to configure a remote builder. For now I have worked around this by requiring builds to not use the daemon. I've put this all into a few scripts which get printed when the VM is executed:

```
======================================================================                                                               
Remote builder has started.      

If this is a fresh VM you need to run the following on the host:  
    sudo ~/.nixpkgs/linuxkit-builder/root-init.sh                 

Then you can use the following to build x86_64-linux derivations: 
    sudo $(cat ~/.nixpkgs/linuxkit-builder/env) nix-build         

Exit this VM by running:         
    kill $(cat ~/.nixpkgs/linuxkit-builder/nix-state/hyperkit.pid)
======================================================================                                                               
```

If you are using Nix Darwin I would really appreciate some help with testing this. I have uploaded a closure of this command:

```
curl https://brianmckenna.org/files/linuxkit-builder.closure.xz | xzcat | sudo nix-store --import
```

Please try following the instructions displayed after executing `linuxkit-builder`. An example expression to build is:

```
with ((import ./. { }).forceSystem "x86_64-linux" "x86_64");

dockerTools.buildImage {
  name = "hello-example";
  contents = [ hello ];
}
```

```
sudo $(cat ~/.nixpkgs/linuxkit-builder/env) nix-build example.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29628
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
