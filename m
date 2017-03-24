From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support declarative container options in imperative setup
Date: Fri, 24 Mar 2017 00:53:40 +0000
Message-ID: <18355.c288903363@nixpkgs.nixlore.dev>
In-Reply-To: <18355@nixpkgs.nixlore.dev>
References: <18355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18355#issuecomment-288903363
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came around this problem while trying to deploy containers via NixOPS. I've done some early experiments.

Declarative containers are currently quite powerful compared to the imperative approach and that's a pity, since NixOPS' container backend is based on the imperative approach via the tool nixos-container.

From researching how containers are actually implemented, I've found that declarative containers take advantage of custom unit files for some settings and they use mode values in the container's configuration file. These values are then used in the startup files of the container.

Imperative containers have way less options for configuration. They use a template unit file based on an empty dummy configuration and the container's configuration file is written by nixos-container instead of being built via Nix.

By manually tweaking the configuration file of my test containers in /etc/containers/ some of the features from declarative containers can be used. They are just not accessible via nixos-container, still they work. That's because the startup scripts of the containers base most of their decisions on this configuration file.

Most of the fragments are defined in this module: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/containers.nix

Based on my current understanding I think that there might be a chance to actually adjust the way how containers are configured, so that the deployment options sit inside of the container definition, like you suggest above. In my experiments I've used a different namespace `config.container` instead of `deployment.container` just because the deployment namespace seems to be more related to nixops. I might be wrong here though.

The idea is to move all options of the declarative containers from `containers.<name>.*` into `containers.<name>.config.*` so that they would reside inside the container's configuration. This way we could also use them in NixOPS and probably also for imperative containers based on a configuration file via nixos-container.

Currently I am thinking that the container's configuration file (or in the imperative case the base of it) should be build by nix and maybe added as a symlink into the system derivation, so that nixos-container could use it from there and the user could inspect it via the system profile. I am not sure if that's having unwanted side effects though, first time I am touching this area.

It would probably also be possible to support adjusted startup scripts based on the same logic which is used for declarative containers. The tricky part would be to tell the template unit file, that we want a specific startup script or snippet to be executed. This might be doable based on a new variable in the container's configuration file, so that the unit template of the host would find the script.

I've made an experiment which demonstrates parts of the idea. Would be great to get some feedback if that's a reasonable direction. For simplicity I've put the code into my nixops fork into this branch: https://github.com/johbo/nixops/tree/exp-containers

The compare view can be found here: https://github.com/NixOS/nixops/compare/master...johbo:exp-containers?expand=1

The following is an example how I've used it in my small test scenario:
```
  cont1 = { config, pkgs, ... }: {
    # NixOPS specific
    deployment.targetEnv = "container";
    deployment.container.host = "nixvm1";

    # This would also work in NixOS, needs a tweaked nixos-container script though.
    container = {
      writeContainerConfig = true;
      privateNetwork = true;
      localAddress = "10.233.0.2";
      hostAddress = "10.233.0.1";
      hostBridge = "br0";
    };
  };
```
