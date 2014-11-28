From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add systemd system sleep hook dir
Date: Fri, 28 Nov 2014 09:36:29 +0000
Message-ID: <5162.c64873619@nixpkgs.nixlore.dev>
In-Reply-To: <5162@nixpkgs.nixlore.dev>
References: <5162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5162#issuecomment-64873619
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos we do stuff differently in many cases. Especially handling stuff where package A drops files in some directory that package B then checks, because this creates hidden dependencies. Other examples are how we handle udev and dbus. On other distribution they all have some dir below /etc for this, but because we have nix, we can do it the nice way. So I do not think we should support every behaviour that people know from other distributions.

Your case for other software that needs this behaviour: It's simply not possible for a package to "install" stuff in /etc (as on other distributions), so there will always be some custom nixos patchwork to tie packages together (upower and systemd in your case), which is also what makes nixos so clean & powerful.

This usecase (running some script when a system wakes up after suspend/hibernate) is perfectly supportable with basic systemd unit dependencies, which makes it more explicit than the "drop in some dir hack", because this way, systemd knows what will happen in advance and `systemctl show` and `systemd-analyze` tools have them show up in their dependency-graphs. There is really nothing missing to get this right without patching systemd.

1) I would strongly advise not to remove the man page, as it explains the relation between the suspend/hibernate services (which we do use) and the associated targets. Yes, there is some mention of stuff in /usr/lib, but I think nixos users generally know this probably does not apply for them, as we don't have /usr/lib at all. There are probably lots of man pages mentioning paths or functionality that only applies to LSB/FHS distributions, and we're not deleting those. Feel free to patch that part out though.

2) I would extend the interface a bit, so we get separate one-shot tasks (units) for every use case.

```
systemd.sleepHooks = {
  upower = "${pkgs.upower}/lib/systemd/system-sleep/system-sleep/notify-upower.sh";
  openvpn = "...";
};
```
