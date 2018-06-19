From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Log stage-{1,2} output to secondary consoles
Date: Tue, 19 Jun 2018 18:29:25 +0000
Message-ID: <42255.c398499543@nixpkgs.nixlore.dev>
In-Reply-To: <42255@nixpkgs.nixlore.dev>
References: <42255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42255#issuecomment-398499543
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sed` dependency can be dropped if desired; proof-of-concept:

```sh
#!/usr/bin/env nix-shell
#!nix-shell -p busybox -i ash --pure
# shellcheck shell=ash
list_consoles() {
        # shellcheck disable=2046
        for console in $(echo "tty1 ttyS0 not-kept"); do echo "$console" ; done | head -n-1
        #                ^ replace with cat /sys/class/tty/console/active
}
for c in $(list_consoles); do
        echo "Logging to $c"
done
```

This [relies on word-splitting, why SC2046 was disabled](https://github.com/koalaman/shellcheck/wiki/SC2046)

(An earlier revision was using `set` while it isn't necessary; I initially overengineered it!)
