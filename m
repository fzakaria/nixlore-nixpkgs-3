From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Mon, 31 Dec 2018 17:23:13 +0000
Message-ID: <52411.c450671340@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-450671340
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ip netns exec` does more than switching the network namespace: it also switches the mount namespace and mounts a private `/sys`.

However, in general, the files in `/sys/class/net` are not indicative of the network namespace you are in, and most programs do not care about them. You can list the network devices in your network namespace with `ip link`. This list is affected by `PrivateNetwork` and `JoinsNamespaceOf` as expected.
