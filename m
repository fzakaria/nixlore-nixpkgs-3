From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: better integration with systemd
Date: Fri, 22 Feb 2019 10:03:04 +0000
Message-ID: <53033.rc259279241@nixpkgs.nixlore.dev>
In-Reply-To: <53033.rc259260600@nixpkgs.nixlore.dev>
References: <53033@nixpkgs.nixlore.dev> <53033.rc259260600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53033#discussion_r259279241
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -503,6 +528,23 @@ in
> [...]
> +            example = [ "OpenFlow10" "OpenFlow13" "OpenFlow14" ];
> +            default = [ "OpenFlow13" ];
> +            description = ''
> +              Supported versions to enable on this switch.
> +            '';
> +          };
> +
> +          # openFlowVersion = mkOption {

`OpenFlow13` is a good default because it's the most commonly supported OpenFlow version among the community (also in most hardware switches).

About the option, I don't know if we should remove it or not actually. `ovs-ofctl` supports having a list of protocols as arguments, which is why I originally removed the `openFlowVersion`, but they are not strictly the same:
- `openFlowVersion` could be the version used with ofctl
- `supportedOpenFlowVersions` is the list of protocols supported by the vswitch

Of course, using `supportedOpenFlowVersions` for both works, but the user won't be able to decide which version is used to push the rules. It is not clear how the protocol negotiation works, but probably it will take the highest compatible version.

I think the use case where you'd want to specify a `openFlowVersion` is limited, also because higher OpenFlow version tries to keep retro-compatibility (at least after 1.3).

A compromise would be that this option defaults `supportedOpenFlowVersions` list. But I don't know if you can reference other config option in a config option...

I agree that the option should be properly deprecated if we actually drop it (I didn't specifically know about this before).
