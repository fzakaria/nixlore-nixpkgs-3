From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Tue, 10 Mar 2020 01:08:35 +0000
Message-ID: <75584.c596851225@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#issuecomment-596851225
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably a good idea to have a generic way to pass parameters to these formats, like how all generators in `lib.generators` take an attribute set with some options you can configure (cc @Profpatsch). E.g. the INI format has varying features across implementations: https://en.wikipedia.org/wiki/INI_file#Varying_features, all of which could be supported with additional parameters to the `lib.generators.toINI` function: https://github.com/NixOS/nixpkgs/blob/169fc2eecaf48348d1d2dc81b500fb55a94518e6/lib/generators.nix#L105-L110 (which I just discussed with @aanderse for https://github.com/NixOS/nixpkgs/pull/81940#discussion_r389391419, from which https://github.com/NixOS/nixpkgs/pull/82208 came to be)

If we don't support such parameters we'll probably end up with multiple different INI types over time, e.g. I know at least one config in NixOS needs [global properties](https://en.wikipedia.org/wiki/INI_file#Global_properties).

I'll take a look at implementing this.
