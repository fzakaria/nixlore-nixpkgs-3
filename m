From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf service: init
Date: Fri, 12 Jul 2019 23:57:03 +0000
Message-ID: <62955.c511066890@nixpkgs.nixlore.dev>
In-Reply-To: <62955@nixpkgs.nixlore.dev>
References: <62955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62955#issuecomment-511066890
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz, I also thought about the loss of the ability to make NetworkManager control resolv.conf and I agree, it doesn't seem important.

@abbradar Ooh, I'm glad the oneshot unit thing worked here. I bet I can apply it other places too...

I'm not entirely comfortable with hoping that nothing will call resolvconf just because we haven't told it to. The consequence if we're wrong is that networking breaks, sometimes, unpredictably, which would lead to bug reports that look similar to #61230.

From a quick `git grep -lFw openresolv` across the whole repo, it looks like `dhcpcd`, `openvpn`, `wireguard`, `strongswan`, `vpnc`, and `wicd` all might potentially invoke it. (Also `network-manager` but I'm okay with believing that at least that will only invoke it if we tell it to.) Removing it from the system path won't necessarily stop them. (But it probably shouldn't be on the system path no matter what...)

Instead I'd prefer to ensure that if something _does_ go wrong, it fails in a predictable way and without discarding the configured settings. Since `resolvconf.conf` is a shell fragment which `resolvconf` sources, a "belt and suspenders" approach here might be to write something like this into it:

```sh
echo "resolvconf is disabled on this system but was used anyway:" >&2
echo "$0 $*" >&2
exit 1
```

Which I hope would help track down things which we didn't expect would be using it.

A more extreme approach would be to set `disallowedRequisites = [ pkgs.openresolv ]` in the `baseSystem` derivation in `system/activation/top-level.nix`. That would prevent the configuration from building if `openresolv` got pulled into it in any way. Getting all configurations to work while being that strict might be tricky though. For one thing, it looks like NetworkManager grabs the `resolvconf` path at build time even if you don't decide to use it at runtime.

I'm not totally convinced that `useHostResolvConf` should be moved into `networking.resolvconf`. I think it's reasonable to expect that setting it should prevent _any_ configuration from discarding the host-provided settings. An assertion along the lines of `config.networking.useHostResolvConf -> !(config.environment.etc."resolv.conf".enable or false)` might be in order?

I'm pretty sure the "import host's resolv.conf into resolvconf" step can be a oneshot service ordered before `network-pre.target` or something. Nothing should be trying to use the network before systemd reaches the `network-online.target` anyway. I'm not even sure why it'd be useful to use both the host's resolv.conf and resolvconf together, honestly. But you're right that this is a separate question.
