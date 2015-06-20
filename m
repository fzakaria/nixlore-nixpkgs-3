From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot use fail2ban out of the box
Date: Sat, 20 Jun 2015 19:34:26 +0000
Message-ID: <8437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8437
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though fail2ban ships with a ssh jail configured, there is no way to enable it, at least that I could figure out.  I had to add the following to my configuration.nix to get it working:

``` Nix
     services.fail2ban.jails.ssh-iptables =
      ''
        enabled  = true
        filter   = sshd
        action   = iptables[name=SSH, port=ssh, protocol=tcp]
        maxretry = 5
      '';
```

The only difference between this and what is shipped is the `enabled = true` line.  It would be awesome to add a configuration option to enable this, perhaps something like `services.fail2ban.jails.ssh-iptables.enable = true` that would add that line for you.

It seems pointless to ship it as is, if what you have to do to use a configuration for ssh is to repeat what is already being put in the jails.conf file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8437
