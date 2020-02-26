From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: allow supplying raw ppd file
Date: Wed, 26 Feb 2020 14:31:51 +0000
Message-ID: <80601.c591455397@nixpkgs.nixlore.dev>
In-Reply-To: <80601@nixpkgs.nixlore.dev>
References: <80601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80601#issuecomment-591455397
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at this case, I really thought you could specify absolute paths to ppd files for `model` and are done with it. :+1:

In general, I wonder how complex it currently is to package custom ppd files and whether that should be the One True Way™ to deal with custom ppd files.
In theory, it shouldn't be more than a simple derivation with a folder `share/cups/model/<manufacturer>/<ppdfile>.ppd`, adding that to `services.printing.drivers = [ pkgs.gutenprint pkgs.foomatic-filters pkgs.hplip custom-derivation ];` and then one should be able to use `model = "<manufacturer>/<ppdfile>.ppd";` - here `model` actually *is* a file path, but a relative one to `share/cups/model`. This is also the case for the `hplip` drivers, which also just copy their ppd files and don't use some form of `drv://` protocol prefix.

As I never required a ppd file that wasn't yet packaged in `pkgs/misc/drivers/` / `pkgs/misc/cups/drivers`, @ryantrinkle what do you think on path to ppd file vs. custom derivation? I would also imagine that if we aren't careful, the path to ppd file could end up more brittle on rebuilds when the file isn't present / its copy in /nix/store gets garbage-collected.

Concretely, I also think that `types.either types.path or types.str;` would lead to a better user experience, probably with an assert that in case type is types.str, it does not start with "/". Even if the options are then less aligned with `lpadmin`, but we're building a wrapper anyway.
