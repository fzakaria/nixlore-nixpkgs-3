From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Mon, 27 Aug 2018 22:10:26 +0000
Message-ID: <45412.c416385609@nixpkgs.nixlore.dev>
In-Reply-To: <45412@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#issuecomment-416385609
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Moredread @calbrecht 

I have taken the suggestions from everyone and here is what I have arrived at with these changes. Please let me know what you think and if this is a good compromise.

The `pkgs.minecraft-server` package changes:
  - exposes multiple versions (with 1.13.1 being default) `minecraft-server1122`, `minecraft-server1130`, `minecraft-server1131`. `minecraft-server = minecraft-server1131`. It is trivial to add older versions.

The `services.minecraft-server` service changes:
  - three new options (instead of previous 20+)
     - `eula`: true/false. This will symlink the eula.txt to `/nix/store/...` it will always overwrite.
     - `whitelist`: default value null will not overwrite `whitelist.json` if user specifies whitelist it will symlink over with `/nix/store/..../whitelist.json` (this does not enfore the whitelist you have to specify that in `server.properties`.
     - `serverProperties`: this was the most controversial option and there is not a perfect solution as far as I am aware. minecraft insists that this file is writable (otherwise it will crash trust me I have tried many different approaches). This means that a symlink to the nix store is not possible. any attributes that the user specifies will be merged with `defaultServerProperties` which can be referenced in the file. If a `server.properties` file already exists it will copy it to `server.properties.old` if that file does not exist (this way it does not throw away previous configuration). Since all the state is managed by nixos all the appropriate ports specified in `serverProperties` will be properly exposed in the firewall. This means that running minecraft on a different port is easy. 

Here is a simple example configuration now for `minecraft-server`.

```nix
  config.services.minecraft-server = {
    enable = true;
    openFirewall = true;
    eula = true;
    serverProperties = {
      view-distance = 15;
      spawn-animals = false;
      white-list = true;
      enforce-whitelist = true;
    };
    whitelist = {
       "aaaaaaa-bbbbbbb-ccccccc-dddddd" = "username";
    };
  };
```
