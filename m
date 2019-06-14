From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Fri, 14 Jun 2019 08:52:56 +0000
Message-ID: <61312.c502027815@nixpkgs.nixlore.dev>
In-Reply-To: <61312@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#issuecomment-502027815
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Yarny0 Thank you for your effort! I understand your reasoning and will address each of your remarks in turn. Please note, that I am in no authority over merging this PR or demanding any changes of you. My code reviews are based on my experience and current understanding of how nixpkgs PRs are supposed to be designed to acceptable to people that actually do have the authority. So, feel free to ignore me.

- No file-based references to outside a nixpkg. This is not negotiable. We try very hard to stick to this rule. Even if you find a package breaking this rule. This one is a normal use-case and does not demand such exception. I am quite sure the upstream hydra server does reject this package as it is right now.
- TSM is of exceptionally poor design (as many closed-source applications) as it does not properly differentiate between static and runtime data. You don't need to copy anything around, and my suggested wrapper script was not doing this at all. You create a tree of links with the proper files in it, which costs virtually nothing. If you look closely, the structures of my suggested approach and your solution slightly differ: In my solution, all configuration files are first generated into the /nix/store and then referenced by the wrapper. So, still nothing points to outside the store. With a heavyweight config-abstraction you could even make sure that the tsm-client never breaks, as it never sees a broken config file. In your approach, you link to modifiable data outside the store and hope nothing goes wrong. Why is that important even if anything works today? Well, in general, you could not vouch for TSM to not deprecate a config option or note choke on a perfectly reasonable config file in the future. Abstraction through modules gives you a way to properly migrate or warn/inform users. Depending on usable external state does not.
- This is true but is a price we are willing to pay. The reasoning goes as follows: This application is broken by design, as it is only useful with a proper configuration file, which is not taken from a reasonable location by default. The approach to get there in nixos is via wrappers in modules. People outside nixos have to write their own wrappers to get to there. No shortcuts that break nixos. This is actually true for most server software on nixos. The apache package, for instance, is completely useless outside nixos for this very reason.
- Why should software linking against tsm-client need that? Anyways, linking software against a library is a package maintainer's task not an ordinary user task. We expect package maintainers to take the burden. (Which you could lighten by putting up a comment explaining how to properly link against TSM including wrappers.)
- True. Inside nixos the package is never used directly, see apache for another example, but only through a nixos module. For outside nixos you can use the `runtimeDependencies` attribute to unconditionally add the packages to the closure. You might actually want to keep the wrapper for `dsmj` (making it double wrapped in the end) and only add `procps` to `runtimeDependencies`.
- True. If you look closely to my suggested wrapper, it allows the respective environment variables to be overridden from the outside at call time. Still, you should at least pin `DSM_LOG`, as I found it annoying that it writes the log to your current directory. So again, TSM comes without sane defaults.
- True. I have nothing against providing the data via environment variables in systemd directly. It was merely a shortcut, once you have the proper values in the wrapped binaries anyway.
