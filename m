From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override options with type of `attrs`
Date: Sun, 19 Apr 2020 00:12:04 +0000
Message-ID: <85508.c615987793@nixpkgs.nixlore.dev>
In-Reply-To: <85508@nixpkgs.nixlore.dev>
References: <85508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85508#issuecomment-615987793
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `type = types.attrsOf types.unspecified;` has the same issue with `mkOverride` as `type = types.attrs`, as seen in [`system.activationScripts`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/activation-script.nix#L65).

P.S. That "FIXME" on the `system.activationScripts` type has been around for a while...
