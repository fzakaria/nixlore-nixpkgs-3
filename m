From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Testing `nixos-rebuild switch`
Date: Tue, 30 May 2017 12:16:25 +0000
Message-ID: <20886.c304859960@nixpkgs.nixlore.dev>
In-Reply-To: <20886@nixpkgs.nixlore.dev>
References: <20886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20886#issuecomment-304859960
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing for switch to a new configuration is already done in the [Taskserver test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/taskserver.nix#L105), but the stackoverflow issue could have been triggered more easily if we'd have a test from an older version to a newer one, not just stable/unstable.

I personally have a similar use-case for something like this in my deployments, where I test whether database migrations work successfully. Unfortunately, this needs a lot of imports from derivations and I usually have eval times of several minutes on these deployments :-/

So I guess testing between releases should probably end up in a dedicated jobset, which has two inputs like `nixpkgs_old` and `nixpkgs_new`, so we have a low eval time. Gong further, this could probably be automated as well, if we just save the disk state for each test in `nixpkgs_old` and run the same test with that disk state against `nixpkgs_new`.

Unfortunately, I think this won't work for more complicated tests, so I'd propose something like a snapshot command in the Perl test driver, which would save the current machine state (including a memory dump).

Having such a snapshot command would also help for speeding up boot times in tests, because all that's needed is to restore the state instead of going through the full boot. The idea of starting with a basic machine would also have that advantage.

Also, I've been thinking about making it easier to switch between system configurations, but didn't yet come up with a very good solution, but these are the ones I had in mind:

  * If a node isn't a function or and attribute set, but a list, use it as a series of generations and make it switchable using something like `$machine->switch(10);`.
    Cons:
      * Could end up in lots of duplicated configuration attributes.
      * Using integer indices would probably make tests very hard to read, imagine 20 generations, you want to switch to generation 13 and now you need to count through all this mess.
  * Use a separate attribute, which in turn contains an attribute set mapping from generation name to the corresponding configuration.
    Pros:
      * No counting of indices anymore.

    Cons:
      * Still with duplicated configuration values.
  * Same as both options before, but use some kind of a delta DSL for transforming the configuration.
    Cons:
       * Complicated, because people would need to learn the DSL.
       * Even more complicated, because it's not so sure which config you want to change.
  * (Mis-)use the module `key` attribute to define conditions for specific generations, for example:
    ```nix
    {
      machine = { lib, ... }: {
        imports = lib.singleton {
          key = "disable-foo";
          services.foo.enable = lib.mkForce false;
        };
        services.foo.enable = true;
      };
    }
    ```
    So the initial generation has service `foo` enabled, but if you do `$machine->switch('disable-foo');` the `foo` service is disabled.
  * Ditch all of these and implement these generations as ordinary module options, so you have something like `config.generations` which reference the configuration values to merge.
    Pros:
      * Easy to understand if you know the module system already.
    Cons:
      * Very tricky to implement because we'd need to merge top-level module attributes, which could trigger an infinite recursion if we reference top-level config attributes.
      * Can be very ugly if lists are involved, because you can't easily patch out single items or filter them (might however be a good idea for the module system in general as well, something like `lib.filterList <prio> <fun>`) so you need to `mkOverride` whole lists.
  * Similar to the previous one but instead of merging configurations, expose these options as boolean values, so the main config would look like:
    ```nix
    {
      machine = { generation, lib, ... }: {
        generations = [ "enabled-foo" ];
        services.foo.enable = generation.enabled-foo;
      };
    }
    ```
Had some more ideas, but I'm currently writing-impaired (broken shoulder and typing with one hand) so I won't list all of them as I didn't come up with a good solution that's both simple and declarative yet.
