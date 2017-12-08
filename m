From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rename mbpfan to macfan
Date: Fri, 08 Dec 2017 04:59:01 +0000
Message-ID: <32266.c350172625@nixpkgs.nixlore.dev>
In-Reply-To: <32266@nixpkgs.nixlore.dev>
References: <32266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32266#issuecomment-350172625
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could still rename our service. To find it in a search for "mbpfan", the package name should be included in the description for .enable. Same for "applesmc module".

No, `services` namespace follows convention that attribute name equals to the actual daemon name. It's not for abstract configuration.

> So i suggest to rename it to macfan, similar to thinkfan.

`thinkfan` is just as misleading as `mbpfan`: the former is a generic fan control program that was originally written for ThinkPad hardware, see below.

It is possible to abstract away all fan control into `hardware.fan.*` module. Both `mbpfan` and `thinkfan` have very little hardware-specific code; actually, `thinkfan` [has none](https://github.com/vmatare/thinkfan):

```
Thinkfan is a simple, lightweight fan control program. Originally designed
specifically for IBM/Lenovo Thinkpads, it now supports any kind of system via
the sysfs hwmon interface (/sys/class/hwmon). It is designed to eat as little
CPU power as possible.
```

While `mbpfan` does hardcode SMC handling: https://github.com/dgraziotin/mbpfan/blob/master/src/mbpfan.c#L258

However, I don't see the point. I have several MacBooks running NixOS and I don't notice any difference between native Linux fan control and macOS fan control. Besides that, fan control (as any hardware control) should be managed at kernel level and not in userspace.
