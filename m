From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: Optimal NixOS integration
Date: Sun, 17 Mar 2019 11:05:51 +0000
Message-ID: <57602.c473655195@nixpkgs.nixlore.dev>
In-Reply-To: <57602@nixpkgs.nixlore.dev>
References: <57602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57602#issuecomment-473655195
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, I'm just interesting whether it will work with different video cards. I only have Intel there.

I also only have Intel but according to the [Arch Wiki](https://wiki.archlinux.org/index.php/backlight):
> All methods are exposed to the user through /sys/class/backlight

it sounds like a good method that should work in most cases.

But we would have to modify the script to consider [`max_brightness`](https://www.kernel.org/doc/Documentation/ABI/stable/sysfs-class-backlight).

According to the Arch Wiki:
> The maximum brightness can be found by reading from max_brightness, which is often `15`.

and on my system `max_brightness` has the value `7500`. So the step size of `10` is either too high or too low in these cases. Using something like `10%` would be better.

> With sway 1.0-rc5, firefox and breeze dark theme they are not visible by some reason.

As long as it works with 1.0 :)

> Home-manager provided a nice way to set i3 declaratively [0].
Could be nice to have that in-tree and shared with i3 or add sway support to home-manager's dingy.

@amazari interesting. I don't think that we can/should move it in-tree (too many configuration options IMO) but I'm assuming that adding a module for `sway` to home-manager would be fine - any volunteers? :)
