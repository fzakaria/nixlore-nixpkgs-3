From: "abraunegg" <abraunegg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Sat, 18 Jan 2020 20:19:36 +0000
Message-ID: <77734.c575934945@nixpkgs.nixlore.dev>
In-Reply-To: <77734@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#issuecomment-575934945
X-GitHub-Login: abraunegg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Use `$XDG_CONFIG_HOME` instead of `.config`. The author of the main package- onedrive, uses .config and not `$XDG_CONFIG_HOME` in `https://github.com/abraunegg/onedrive/blob/master/docs/USAGE.md`. I would prefer using XDG but would go with .config because that's what the author seemingly uses, not sure what he's doing in code

@SRGOM 

Great question. Based on extensive testing and fixing issues / bugs from the original client, many distro's do not set correctly the `XDG_CONFIG_HOME` value, combined with that if the system is entirely headless (no X11) this value will also not exist.

In the code itself (config.d) there is the following:
```
// Determine the base directory relative to which user specific configuration files should be stored.
if (environment.get("XDG_CONFIG_HOME") != ""){
	log.vdebug("configDirBase: XDG_CONFIG_HOME environment variable set");
	configDirBase = environment.get("XDG_CONFIG_HOME");
} else {
	// XDG_CONFIG_HOME does not exist on systems where X11 is not present - ie - headless systems / servers
	log.vdebug("configDirBase: WARNING - no XDG_CONFIG_HOME environment variable set");
	configDirBase = homePath ~ "/.config";
}
```

This allows to check if `XDG_CONFIG_HOME` is set, but if not use `~/.config` 

If NixOS is reliably setting `XDG_CONFIG_HOME` 100% of the time, and this is the norm for the distro from a documentation perspective, I would rather you follow your documentation standards than 'break' that just for this application.

Other than that, the documentation changes / additions look fine to me.
