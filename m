From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Thu, 16 Aug 2018 13:12:09 +0000
Message-ID: <40399.c413540402@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-413540402
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp Yes, you can do something roughly like this:

```nix
{ config, pkgs, ... }:

let

# Download nixpkgs from master (you may want to pin a commit, or maybe
# the unstable channel, instead):
unstableSrc = fetchTarball "https://github.com/NixOS/nixpkgs/archive/master.zip";

# The above gives is the raw (unimported) Nix source, which we'll need
# in a second, but we also need to import the actual package set:
unstable = import unstableSrc {};

in {
  # Import the module itself from unstable:
  imports = [
    "${unstableSrc}/nixos/modules/services/monitoring/datadog-agent.nix"
  ];

  config = {
    # Pick the relevant packages into your local overrides:
    nixpkgs.config.packageOverrides = base: base // {
      inherit (unstable) datadog-agent datadog-integrations-core;
    };

    # And use the module:
    services.datadog-agent = {
      enable     = true;
      apiKeyFile = whatever;
      tags       = [ "my-env" ];
    };
  };
}
```

I wrote this from memory so it may be slightly off, but that's roughly how we do it atm.
