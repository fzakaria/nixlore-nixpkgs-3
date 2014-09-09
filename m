From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unset mutableUsers requires a json file?
Date: Tue, 09 Sep 2014 20:38:03 +0000
Message-ID: <4016.c55030630@nixpkgs.nixlore.dev>
In-Reply-To: <4016@nixpkgs.nixlore.dev>
References: <4016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4016#issuecomment-55030630
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm using https://github.com/edwtjo/nixcfgs/blob/master/tempest.nix as my configuration.nix

This next bit might be unrelated but it isn't sufficient for me to set mutableUsers=true in configuration.nix. I need to set config.mutableUsers=true. Otherwise I get:

```
error: The option `mutableUsers' defined in `/etc/nixos/configuration.nix' does not exist.
```

If I surround everything in configuration.nix with config, like so "{ require = [..]; config = {..}; }" I get:

```
error: Module `/etc/nixos/configuration.nix' has an unsupported attribute `require'.
```

And finally if I surround almost everything in configuration.nix with config but leave say networking I get:

```
error: Module `/etc/nixos/configuration.nix' has an unsupported attribute `networking'.
```
