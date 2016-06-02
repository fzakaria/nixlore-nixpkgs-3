From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is restarted instead of reloaded on configuration changes
Date: Thu, 02 Jun 2016 21:36:58 +0000
Message-ID: <15906.c223430303@nixpkgs.nixlore.dev>
In-Reply-To: <15906@nixpkgs.nixlore.dev>
References: <15906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15906#issuecomment-223430303
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I gave this a try. This is the result: https://github.com/bobvanderlinden/nixpkgs/commit/6ebda67fda393a462b8466c6f2b61195508e6b58

I tested this using:

```
nix-build -E 'import ./nixos { configuration = { boot.loader.grub.enable = false; fileSystems = [{mountPoint = "/"; device="/dev/something";}]; services.nginx = { enable = true; checkConfiguration = true; }; }; }'
```

First problem is that `build-use-chroot = false` should be set in `nix.conf` (or using commandline). After that `nginx -t` does run, but the check gives errors, because the file permissions aren't correct. The check is run under `nixbld` instead of the `nginx` user. I'm not sure how to work around this yet, but `build-use-chroot = false` by itself is kind of a show-stopper. I'd rather not have that setting on a production server ;).

In search for a better solution I found `switch-to-configuration.pl` and `nixos-rebuild.sh`.

(Potential solution 1) It has a list of services that it needs to reload (apart from restarting). I get why it would currently restart nginx (the configuration path has changed, so the whole service file changed, so a reload won't do much good), but how do you actually get services in that reload-list at all? (`/run/systemd/reload-list`) It seems a bit magical to me, but if Nginx would to be reloaded it would solve most problems already. 

From what I found there, the activationScripts are also not a viable option. It is run after services are stopped and, if the scripts were to fail, it seems the switch isn't rolled back.

(Potential solution 2) It seems that the most promising step would be to modify `nixos-rebuild.sh`. After copying the system closure, but before setting the system profile to the new closure: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-rebuild.sh#L335
Some kind of assertion script (just like the `/bin/switch-to-configuration` or `/activate` script) that will cause nixos-rebuild to stop if the script fails.

Would one of these potential solutions be worth working towards? Which one is most viable? Solution 2 is a rather fundamental change instead of just a simple addition for nginx... but I cannot find a better way to do this atm. Suggestions are very welcome!
