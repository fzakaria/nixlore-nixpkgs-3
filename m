From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Sun, 28 Apr 2024 18:39:04 +0000
Message-ID: <49415.c2081595111@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-2081595111
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp

> `systemctl restart` has the problem that it is less correct and can lead to subtle bugs. Hence we don't default to it.

> The current order is:
> 
>     1. stop
>     2. activate configuration
>     3. (restart if opted in with `stopIfChanged = false` ; intead of stop)
>     4. daemon-reload
>     5. start

Cannot we just replace `5. start` by `restart`?

The service would still be `stop` in the earlier step.

But `restart` would make sure that if a timer triggered a restart duing `1. stop`, 

I believe that's what @Gabriella439 meant in https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-601936292: To replace `1. stop + 5. start` by `1. stop + 5. restart`, not to replace the whole thing by a single `restart`.

So, concretely, I propose:

https://github.com/NixOS/nixpkgs/blob/f7ae5ead090e8b217e425d0326d83cb857a5c518/nixos/modules/system/activation/switch-to-configuration.pl#L944-L946

```diff
-     print STDERR "starting the following units: ", join(", ", @units_to_start_filtered), "\n"
+     print STDERR "starting (via restart, see #49415) the following units: ", join(", ", @units_to_start_filtered), "\n"
 }
-system("$new_systemd/bin/systemctl", "start", "--", sort(keys(%units_to_start))) == 0 or $res = 4;
+system("$new_systemd/bin/systemctl", "restart", "--", sort(keys(%units_to_start))) == 0 or $res = 4;
```

**Edit:**

This doesn't work trivially, it makes the system hang because it restarts the network. Why? Because in [this commit](https://github.com/NixOS/nixpkgs/commit/475df1a3508925fad24564eb86386f8dee469405#diff-c5a656ad8eb4fd2a44c6523c5cfc4f0b670c231054f9f0533f78702ca06b8764R405-R407) the logic was introduced that **what's started isn't actually what's printed**:

```perl
print STDERR "starting the following units: ", join(", ", @units_to_start_filtered), "\n"
                                                                          ^
                                                                          _filtered here

system("$new_systemd/bin/systemctl", "start", "--", sort(keys(%units_to_start))) == 0 or $res = 4;
                                                                            ^
                                                                            NO _filtered here
```
