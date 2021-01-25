From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Mon, 25 Jan 2021 05:48:28 +0000
Message-ID: <59211.c766559642@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#issuecomment-766559642
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there are a few more issues here:

1. the canonical name for parameters that are passed straight through is `settings` and not `configOptions`.
2. `builtins.toJSON` has been deprecated in favour of `pkgs.formats.yaml` (this also means you can drop the `remarshal` invocation)
3. the type of the new `configOptions` (settings) then becomes pkgs.formats.toyaml.type (see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/sddm.nix#L12)
4. we need to provide *some* defaults - it's currently just an example. For one, the logging dir should be specified this way. The proper way to do that is to define an attrset with those and then use `(lib.recursiveUpdate defaults cfg.settings)` to allow everything to be overridden. Refer to sddm again for a way to do that.
