From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: warn if new release is out
Date: Wed, 02 Dec 2026 20:18:30 +0000
Message-ID: <20182.c7357534520@nixpkgs.nixlore.dev>
In-Reply-To: <20182@nixpkgs.nixlore.dev>
References: <20182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20182#issuecomment-7357534520
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else finds this useful to know: nixos stable releases configure `/etc/os-release` with a `SUPPORT_END` field (see [release branch-off instructions](https://nixos.github.io/release-wiki/Branch-Off.html#on-the-release-branch), and [the value for nixos 26.05](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/misc/version.nix#L61)).

For example, here's how things look on a machine running NixOS 26.05 right now:

```console
$ hostnamectl | grep OS
    Operating System: NixOS 26.05 (Yarara)
         CPE OS Name: cpe:/o:nixos:nixos:26.05
      OS Support End: Thu 2026-12-31
OS Support Remaining: 4w
```

If you happen to run prometheus, the node exporter conveniently includes this information (`node_os_support_end_timestamp_seconds`), so you could alert on that moment getting close, or being in the past. For example, see https://github.com/NixOS/infra/pull/1318.

I think this framing ("is my OS unsupported?") is more correct than the OP's framing ("is there a new release out?"). For example, perhaps someday we do LTS releases (in which case a new release isn't necessarily actionable, as your current release is still supported), or we stop doing stable releases (in which case there is no new release, but you still want to know that your OS is unsupported).
