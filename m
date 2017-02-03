From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _module in json for options
Date: Fri, 03 Feb 2017 10:52:03 +0000
Message-ID: <22258.c277219340@nixpkgs.nixlore.dev>
In-Reply-To: <22258@nixpkgs.nixlore.dev>
References: <22258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22258#issuecomment-277219340
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `_module` is an internal artifact of the module system evaluation.  In this case the options definitions are submodules, and all submodules got these extra `_module.args` and `_module.check` options added [1].  The name argument is provided by the `listOf` option type [2], which names the option based on their position in the list.

These options are part of the module system and are made to be used by the module / submodule system.  I would recommend against doing a `toJSON` for converting the configuration, as this would prevent the addition of options made to abstract common configuration in the future, if needed. (thus not modular)

Instead I would suggest that you create an option named `jsonConfig` with the `attrs` type, which aggregates what you want to generate, and filter out these `_module` options from the submodules.

[1] https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L39-L57
[2] https://github.com/NixOS/nixpkgs/blob/master/lib/types.nix#L184
