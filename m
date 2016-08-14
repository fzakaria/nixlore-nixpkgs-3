From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge container configurations correctly.
Date: Sun, 14 Aug 2016 13:14:22 +0000
Message-ID: <17365.c239672887@nixpkgs.nixlore.dev>
In-Reply-To: <17365@nixpkgs.nixlore.dev>
References: <17365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17365#issuecomment-239672887
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nbp Well, config is used by the module system, and also as an option name. I see no conflict as you can access the config option with config.config, right ?

Yes, but there is no value at all in calling the module system twice, here.  And I think having a `config` option is more likely to confuse the module system in how the content should be interpreted, as well as all the users of the containers, because writing something  like:

``` nix
{
    containers.test-1.config = {
            networking.extraHosts = ''
                10.10.10.10 bla1
            '';
        };
}
```

should be equivalent to:

``` nix
{
    containers.test-1 = {
            networking.extraHosts = ''
                10.10.10.10 bla1
            '';
        };
}
```

for submodules.

> eval-config.nix should not be necessary, but is helpful here because it pulls all NixOS modules in the definition of the submodule. How would you do that with types.submodule ?

All NixOS modules, can be provided to the module system as an option definition in `eval-config.nix`, in which case extra modules can be loaded by simply using this list as the `inherits` attribute for the container submodule.  There is no need for manually calling `eval-config.nix`.

> That file also takes into acount "NIXOS_EXTRA_MODULE_PATH". Should we duplicate its content ?

If `eval-config.nix` set the content of extraModules as an option definition, then this can be re-used in any submodule, identically.  More over, these can be extended with custom configuration, such as making a container with a custom module, which is used no where but in this one specific container.

> All in all, we need your help to understand @shlevy's comment in https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/eval-config.nix#L5-L10, outlining that containers could use types.submodule, but also implying that it is not possible right now.

I do understand this comment, and this comment is mostly out of date by the fact that we now have the ability to extend the module system arguments from the `_module.args` option within the module system.
