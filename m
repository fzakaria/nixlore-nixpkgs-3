From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Start session D-Bus daemon via systemd user units
Date: Mon, 05 Sep 2016 02:14:18 +0000
Message-ID: <18222.c244645110@nixpkgs.nixlore.dev>
In-Reply-To: <18222@nixpkgs.nixlore.dev>
References: <18222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18222#issuecomment-244645110
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman,

>   @peterhoeg my point is about disabling dbus user if there's no X at all,
>   not if certain users have it or not. If no user has X, then disable it.

While the usage of dbus is limited outside X (compared to inside X), it
is not completely pointless and only expected to increase.

>   Why do you want this much to use upstream systemd units? In NixOS we often
>   write our own units, it's just fine. Systemd units are so easy it's not a
>   problem to maintain them.

For 2 reasons:

1) Philosophical: The proliferation of init.d scripts in the past was obviously very
bad - one of the ideas behind systemd is that the service definitions
are standardized across distributions by being written by upstream that
supposedly knows the service in question the best.

2) Practical: "Code" we don't write, we don't have to maintain.

/Peter
