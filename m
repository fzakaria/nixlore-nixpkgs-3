From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot use fail2ban out of the box
Date: Sat, 08 Aug 2015 22:25:00 +0000
Message-ID: <8437.c129058259@nixpkgs.nixlore.dev>
In-Reply-To: <8437@nixpkgs.nixlore.dev>
References: <8437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8437#issuecomment-129058259
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a shorter method to enable the jail. This is definitely non-obvious tho. The module I use to enable fail2ban and the ssh-iptables jail contains

```
services.fail2ban.enable = true;
services.fail2ban.jails.ssh-iptables = "enabled = true";
```

The configuration option for jails uses the lines type. This will append, with a newline, the values all modules add to the same config. In this case the "enabled = true" config lines for ssh-iptables jail will be appended to the ssh-iptables jail config defined within the fail2ban module. This will result in the jail config:

```
[ssh-iptables]
enabled = true
filter   = sshd
action   = iptables[name=SSH, port=ssh, protocol=tcp]
maxretry = 5
```

If this method makes sense and sounds reasonable then I think updating the docs would suffice. Otherwise I think the "enable" config option of a jail should be partitioned from the config option for the configuration text of the jail.
