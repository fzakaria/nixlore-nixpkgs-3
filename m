From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a service abstraction layer
Date: Sat, 20 Dec 2025 22:47:44 +0000
Message-ID: <26067.c3678181285@nixpkgs.nixlore.dev>
In-Reply-To: <26067@nixpkgs.nixlore.dev>
References: <26067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26067#issuecomment-3678181285
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're in development
- https://github.com/NixOS/nixpkgs/issues/428084

The original proposal here did not go into much specifics beyond an architectural "layer".
Modular services is a concrete implementation of these ideas, but I find "layer" to be an insufficient tool for describing the architecture.
Instead, I'd like to summarize modular services architecture as

- handling variance between platforms and their init systems
  - *modules as mix-ins* for handling variance between platforms and their init systems
- separation between *naming* and definition using `imports` into `submodule`
  - *empty submodules* as "slots" the can become anything depending on mix-ins

Expressions come together from four places
- core skeleton (reused by platform integration modules, "finishable software", vendoring ok, RFC material)
  - portable options like `argv`
  - general scaffolding enabling sub-services: tree-like compositions of services that are deployed together
- platform integration modules
  - non-portable options like `systemd.whatever`
  - config file generation
  - integration into configuration manager such as NixOS, e.g. `users.services` option
- service modules
  - how does one run and configure e.g. postgres?
- user configurations
  - user configuration at the level of the configuration manager (e.g. NixOS): what services exist, in which context, and how do some of them interrelate? `system.services.mywebapp = ...;` with references to `config.system.services.my-global-db` etc.
  - for any given service instance
    - an `imports` to make it behave like e.g. postgres
    - definitions that go into e.g. postgres-specific options
    - any overrides, e.g. extra environment variable, systemd hardening tweaks

Are those layers, ordered from low to high?
Maybe NixOS has layers? `boot` and `environment` could be "lower" than most `services.<name>`.

Feels hand-wavy, but I guess that's architecture for ya :)

I guess the arbitrary nesting of sub-services threw me off. That doesn't feel like layering at all, but that's ok.
*The layers are at the mix-in level*, just like they would be when implemented purely in established NixOS-like patterns. NixOS is the largest set of mixins I've ever seen, with few other types of "large-scale composition" to speak of besides specialisations, nixos-containers.
