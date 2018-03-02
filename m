From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inotify.max_user_instances default very low for using containers
Date: Fri, 02 Mar 2018 14:33:43 +0000
Message-ID: <36214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36214
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `max_user_instances` sysctl limit defaults to 128 on NixOS and per user. When NixOS containers (`nixos-container` or declarative containers) are used, the inotify instances for `root` add up _across_ containers, thus leading to exhaustion and `Too many open files` already for a few containers.

In my case it happened with ~20 containers.

This is explained in https://kdecherf.com/blog/2015/09/12/systemd-and-the-fd-exhaustion/

https://stackoverflow.com/questions/535768/what-is-a-reasonable-amount-of-inotify-watches-with-linux explains that one inotify _watch_ takes 1 KB (note, this is _not_ one of the 128 _instances_, but it allows to estimate how much RAM can be maximally used per user, by multiplying `1KB * max_user_instances * max_user_instances`).

When watches are not used, the limit has no effect on RAM, so setting an upper limit is mainly a safeguard against accidental self-RAM-DoS (when a user goes wild and creates tons of watches; the 1KB are kernel memory so it cannot be swapped).

Docker sets `fs.inotify.max_user_instances=8192` (https://github.com/moby/moby/issues/1044).

Perhaps we want to set `max_user_instances` to a higher default than 128 (e.g. `boot.kernel.sysctl."max_user_instances" = 8192;`), or document in the manual that you should do that if you use `nixos-containers`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36214
