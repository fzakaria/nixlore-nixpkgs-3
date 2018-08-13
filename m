From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Mon, 13 Aug 2018 06:14:56 +0000
Message-ID: <44923.c412417866@nixpkgs.nixlore.dev>
In-Reply-To: <44923@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#issuecomment-412417866
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a quick look into this: `thermald` doesn't seem to have a config file verification mode so I won't be able to use exactly the same approach and maintain config file checking. 

With that in mind it seems like we're evaluating two options

### Use nixos options

Pros:

- Current state, no extra work for me
- Full documentation for all options
- Static checking for config
- Consistent with the long-term approach we want to take for nixos config generation?

Cons:

- Will negatively impact nixos evaluation time due to a bug that may take a long time to be fixed.

### Use a generic semantic type and compile it to config

This is the newly suggested option

Pros:

- No impact on nixos evaluation time
- Doesn't require updates to the module if new config is added to `thermald`

Cons:

- Config cannot be checked for validity unless I do something like writing a DTD for thermald. (`thermald` doesn't have a config checker).
- No documentation for config options 

### Use a specific semantic type and compile it to config

~~This option is the same idea as above except I could encode a more specific type system that matches the allowable config in `thermald`. (I haven't tried this option so I'm not sure if it will actually work but it feels theoretically possible)~~

~~Pros:~~

~~- No impact on nixos evaluation time~~
~~- Config can be checked for validity~~

~~Cons:~~

~~- No documentation for config options~~
~~- Requires updates if `thermald` config changes~~

I had a look at this approach and realised I don't think I can implement it without basically re-implementing submodules!

## What to do?

Overall I'm not sure what approach to take. I'm not a big fan of introducing a generic config syntax tree since it won't have any static checking and will fail at runtime if the config is incorrect. But I also don't want to slow down the evaluation time for everything.

Ultimately I guess what I need to know is:

- Is the slowdown to nixos evaluation significant enough to be worth doing a bunch of work?
- Would we be happy with the semantic type config approach even if the results can't be validated?

Given that is can't be validated my preference is to keep the current approach but I'm open to trying alternatives if that's not palatable \:)
