From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: create new service
Date: Tue, 04 Dec 2018 20:04:50 +0000
Message-ID: <51306.rc238818262@nixpkgs.nixlore.dev>
In-Reply-To: <51306.rc238550103@nixpkgs.nixlore.dev>
References: <51306@nixpkgs.nixlore.dev> <51306.rc238550103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51306#discussion_r238818262
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,221 @@
> [...]
> +      enable = mkEnableOption "CockroachDB Server";
> +
> +      listen = addressOption "intra-cluster communication" 26257;
> +
> +      http = addressOption "http-based Admin UI" 8080;
> +
> +      locality = mkOption {
> +        type = types.nullOr types.str;

> Maybe generic modules might not know, but let's say you have a module that defines these values by discovery of other nodes, eg. this comes into my mind, where the build slaves for Hydra are discovered using the nodes attribute.

That use case works fine, unless I'm missing something -- just set the `locality` setting based on the attribute values you produce. After all, *you* are writing the code to instantiate `services.cockroachdb`, so just do it right there. You're done! The real question is, *why do you want to set locality in two places, in two modules*? Locality is really a cluster-level concept, and the keys/values must be the same for every node in the cluster. It's not something generic modules can (or should) have an interest in, really. Furthermore CockroachDB is a "global service" for NixOS, like most services -- there can't be more than one of it at a time (though it may serve multiple uses). In a sense, it's just like a stronger version of something like the `port` setting -- of which, there can only be one *meaningful* instantiation of it.

So under the assumption that one NixOS instance = one CockroachDB node, there is really *only* one global possible locality configuration for any usage of `services.cockroachdb`. And there's no generic module that can know how to configure that. Any module that *does* set it has to be done with your specific deployment in mind. In your scenario, *you're already writing code* to instantiate the module.

The use case that won't work here is if you want to import module `a.nix` and `b.nix` and have them both, somehow, set locality information (specifically locality: they can set other mergeable options just fine). For example, `a.nix` could say `planet=earth` and `b.nix` could say `continent=us`, and they would like to "share" the CockroachDB service, and enable it themselves each. This seems like a misdesign. First off every locality setting must be consistent across all nodes, so every node has to now have `a.nix` and `b.nix` instantiated, or have it replicated (which is a weird workaround, say, if you don't want to enable `b.nix`, but now you have to duplicate the options). Second, if they're going to share a database, you probably want to configure it *independently* of either module, in a single place -- and you can fix that yourself!

(This is sort of a bigger problem with the module system in general and also affects things like PostgreSQL. A lot of things try to offer extensible attributes through merging so that one service can perform multiple roles -- it can be 'reused' through other services -- but it often hits lots of fiddly edge cases because NixOS modules are a *global* concept -- for example, two services can configure/demand mutually exclusive things from a service. In an ideal world, it would be possible to instantiate any module at an arbitrary number of call-sites and have multiple copies coexist, of course. I'm sure you know all this, though)

In short, I think any generic module can't (and should not) have any interest in the locality information, and any situation where you *do* want it should be done by a instantiation of it, per instance, in a single place. I'm having a very hard time coming up with use cases where this doesn't work out?
