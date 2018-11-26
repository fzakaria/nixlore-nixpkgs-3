From: "cprussin" <cprussin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option to make dhcpcd non-blocking
Date: Mon, 26 Nov 2018 19:55:43 +0000
Message-ID: <50930.c441775955@nixpkgs.nixlore.dev>
In-Reply-To: <50930@nixpkgs.nixlore.dev>
References: <50930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50930#issuecomment-441775955
X-GitHub-Login: cprussin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the last few days, I've done a bit more research, and I now think the problem here is actually about unit ordering.

I think it makes sense for `dhcpcd.service` to block `network-online.target`, however as it is configured, it blocks `network.target` (see [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/dhcpcd.nix#L165)).

I've solved this locally by adding `systemd.services.dhcpcd.before = lib.mkForce [ "network-online.target" ];`.  Since `systemd-user-sessions` blocks on `network.target`, this is sufficient.  However, I notice that `multi-user.target` (and thus `graphical.target`) blocks on `network-online.target` as well (I'm not sure where this is coming from, I haven't found any unit setting up a `Before` or `After` that would cause this).  This hasn't posed a problem for me, but it sure seems wrong.

So essentially it seems to me like `network.target` and `network-online.target` are used inconsistently, and certainly not consistent with the [systemd docs](https://www.freedesktop.org/software/systemd/man/systemd.special.html), which specifically mention that:

> Units that strictly require a configured network connection should pull in network-online.target (via a Wants= type dependency) and order themselves after it. This target unit is intended to pull in a service that delays further execution until the network is sufficiently set up. What precisely this requires is left to the implementation of the network managing service.

> Note the distinction between this unit and network.target. This unit is an active unit (i.e. pulled in by the consumer rather than the provider of this functionality) and pulls in a service which possibly adds substantial delays to further execution. In contrast, network.target is a passive unit (i.e. pulled in by the provider of the functionality, rather than the consumer) that usually does not delay execution much. Usually, network.target is part of the boot of most systems, while network-online.target is not, except when at least one unit requires it. Also see Running Services After the Network is up for more information.

I believe the correct fix here is:

1) Change the `dhcpcd` (and any other similar package) unit definition to block `network-online.target` instead of `network.target`.
2) Fix the dependency between `multi-user.target` and `network-online.target`.

If some of you lovely more experienced nixos contributors can weigh in and let me know if this plan sounds right (and help me track down whatever is enforcing that `multi-user.target` is after `network-online.target`), I'm happy to whip up a PR.
