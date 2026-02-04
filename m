From: "eduhoribe" <eduhoribe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Wed, 04 Feb 2026 12:33:05 +0000
Message-ID: <63489.c3847178525@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-3847178525
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option (and possibly the less invasive if you already use Home Manager) would be using `plasma-manager`.
There is an example from them [here](https://github.com/nix-community/plasma-manager/blob/fe54ea85c6e4413fba03b84d50f2b431d2f7c831/examples/home.nix#L287). It is even possible to lock this setting from being changed by the **System Settings** window if you do something like this:

```nix
{ ... }:

{
  # ...

  programs.plasma = {
    # ...
    configFile = {
      # ...
      baloofilerc."Basic Settings"."Indexing-Enabled" = {
        value = false;
        # Forces kde to not change this value (even through the settings app).
        immutable = true;
      };
    };
  };
}
```
