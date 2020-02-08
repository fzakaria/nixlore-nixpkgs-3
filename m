From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban module configuration: Fatal: can't open lock file /run/xtables.lock: Read-only file system
Date: Sat, 08 Feb 2020 21:44:08 +0000
Message-ID: <41422.c583779878@nixpkgs.nixlore.dev>
In-Reply-To: <41422@nixpkgs.nixlore.dev>
References: <41422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41422#issuecomment-583779878
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no ideas how to implement

Basically by adding something like this:
```nix
assertions = [
  {
    assertion = config.services.fail2ban.enable == config.networking.firewall.enable;
    message = "fail2ban can not be used without a firewall";
  }
];
```

This issue is the result of being able to start fail2ban with the default actions without having a firewall available. I did not notice the new variant, but as it allows using something else than `iptables`, that assertion is not useful.

I would suggest that the new version for the fail2ban service resolves this issue, as it gives direct access to the used ban action (and allows custom actions/filters by using a different/custom `package`). So it should hopefully be more or less clear that the ban action needs to be available (and it is probably impossible to check whether the ban action works when building the system).
