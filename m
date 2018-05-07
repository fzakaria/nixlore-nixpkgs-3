From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Pure nixos-rebuild mode that ignores current system state.
Date: Mon, 07 May 2018 04:39:46 +0000
Message-ID: <40066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40066
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem:

 To this day I am not totally sure what the list of impure references can affect my system build, but I feel they might include:

- My desktop machine channel changing.
- Accidentally leaving NIX_PATH set to something.
- nixpkgs-conf file existing.
- overlays on my system
- others?

The result is that I feel It is difficult to have reproducible server deployments that don't depend on the state of my desktop machine without ad hoc wrapper scripts that wipe NIX_PATH and then re-run nixos-rebuild. Even then I am unsure if i have purged all impurities from my server build, and I suspect many people are doing this their own way with ad hoc scripts, (especially for server deployments).

Perhaps it would be nice if some functionality like this were included in nixos-rebuild

I am imagining something like an option to nixos-rebuild that wipes NIX_PATH and ensures your deployment is totally reproduce-able and can never depend on any state that isn't in a given nix expression.
```
$ nixos-rebuild --pure  ./machine.nix switch
```

machine.nix
```
{
  pkgs = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/b0dac30ab552a59b772b4fe34c494b107fce01e5.tar.gz";
    sha256 = "064vg2m7n92spjzjck3hia38afjpv026641ih0jlh5knsjk099j0";
  };

  config = {config, pkgs, ...}:
  {
    imports = [ "${pkgs}/nixos/modules/virtualisation/google-compute-config.nix" ];
  };
};
```


Feedback?

Another note, https://nixos.wiki/wiki/FAQ/Pinning_Nixpkgs could also have a section on "pinning_nixos" which is a similar, but slightly different topic.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40066
