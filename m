From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS config option to disable networking entirely
Date: Wed, 17 Jul 2019 20:09:25 +0000
Message-ID: <63541.c512549320@nixpkgs.nixlore.dev>
In-Reply-To: <63541@nixpkgs.nixlore.dev>
References: <63541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63541#issuecomment-512549320
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the bot is ignoring me.

After trying to figure out how the new resolvconf module should interact with this setting, I'm having second thoughts about some of this. I've changed the `etc.hosts.source` bit to just check whether the file exists rather than checking whether networking is enabled... and I'd appreciate feedback on the following questions!

The big issue is that settings like `services.resolved.enable` need to evaluate to `false` when networking is disabled, because other modules like `config/nsswitch.nix` change behavior accordingly... but I only changed e.g. `system/boot/resolved.nix` to check that both `services.resolved.enable` and `networking.enable` are true, so whether `resolved` is actually enabled isn't fully determined by `services.resolved.enable`.

How should that work instead? We should be setting the config option itself based on the value of `networking.enable`, right? But how strongly should that be enforced?

- `services.resolved.enable = mkIf (!config.networking.enable) (mkDefault false)` means someone can override it somewhere else.
- `services.resolved.enable = mkIf (!config.networking.enable) false` means someone can override it somewhere else, but only using `mkForce`.
- `services.resolved.enable = mkIf (!config.networking.enable) (mkForce false)` means even a `mkForce` somewhere else can't override it.

This pattern should probably be packaged up in `config.lib.networking.required` or something like that, so the assignments look like `services.resolved.enable = networking.required`.

Another question is, should every module that accesses anything in the `config.networking` hierarchy perhaps be disabling itself if networking is disabled? And if so, is there a better way than just adding something like the above in all ~93 such modules and hoping that authors of new modules will do the same?

Finally of course there's @abbradar's observation that the check for unsatisfiable systemd units could be a global thing rather than special for networking. I've dropped my patch for that from this pull request because I think it should get more thought.
