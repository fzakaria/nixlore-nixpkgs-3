From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Decide and document scope of configuration
Date: Wed, 02 Jan 2019 23:17:36 +0000
Message-ID: <51630.c451015262@nixpkgs.nixlore.dev>
In-Reply-To: <51630@nixpkgs.nixlore.dev>
References: <51630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51630#issuecomment-451015262
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cyounkins 

> Configurations can depend on /nix/store paths (eg systemd unit path to binary, lighthttpd config wants path to perl

There is nothing bad here, right? 

> Should we describe configuration options in nixpkgs? All or a subset?

My rules of thumb:
- if you want this configuration option to be discoverable by NixOS newcomers, expose it as NixOS option and write good documentation on how can it helps life
- if it is impossible to define in `.extraConfig` style, but it is of great importance, expose as an option
- otherwise provide `.configFile` and `.extraConfig`
- one more desire is to expose functions used to generate config. So that it would be possible to do https://github.com/NixOS/nixpkgs/pull/22209 entirely in `configuration.nix`. As of now it is extremely hard to do such overrides, have to fork module.

> Do we generate configuration in Nix then write it out, or attempt to patch a copied config?

Generate. Patching isn't much composable (but there can be hacks like
```
configPatch = mkOption {
  type = types.str; # note, not type.lines, but str, which forbids any merges
  example = ''
    sed 's/xxx/yyy/g' "$1"
  '';
  description = "run this patch over default configuration";
};
```
)
