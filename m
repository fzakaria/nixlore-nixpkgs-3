From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/less: add configuration assertions
Date: Mon, 15 Apr 2019 20:14:33 +0000
Message-ID: <59517.c483401284@nixpkgs.nixlore.dev>
In-Reply-To: <59517@nixpkgs.nixlore.dev>
References: <59517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59517#issuecomment-483401284
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah yeah, using mkForce would work, but it's still weird to have to explicitly mkForce {} if you didn't set this option in your own configuration to get rid of an assertion failure.

I'm afraid I have to disagree here: a hypothetical third-party module for `less` expects those options to have a certain value to function properly. IMHO explicitly overriding values basically means that you leave a supported "path" and you'll probably experience edge-cases.

I always think twice before using `mkForce` to achieve something, so I consider such a behavior actually a good thing :sweat_smile:

> Here's some more examples of options overriding other options: systemd.sevices.<name>.serviceConfig.ExecStart overrides systemd.services.<name>.script (and there's many more of such in systemd), many configFile/passwordFile options, environment.etc.<name>.source overrides environment.etc.<name>.text, programs.bash.shellAliases overrides environment.shellAliases, and more.

I'm probably missing something, but having i.e. `ExecStart` and `script` set causes an evaluation error as I'd expect:
```
error: The unique option `systemd.services.foo.serviceConfig.ExecStart' is defined multiple times, in `<unknown-file>' and `/home/ma27/Projects/nixpkgs/nixos/modules/system/boot/systemd.nix'.
```
`{programs.bash,environment}.shellAliases` seem to be merged together, but you're right, single keys might override each other.

> Usually you'd implement this by using configFile = mkDefault generatedConfigFile, then you wouldn't need nullOr in its type, and people could nixos-option ..configFile to see what the config file is in any case. (I also just noticed that this module uses builtins.readFile on the configFile, which is bad because it disallows config files that depend on derivations)

Hmm that sounds in fact way better. Another option that came to my mind was to provide some kind of `extraConfig`, but that would make merging inside the module system harder again.
