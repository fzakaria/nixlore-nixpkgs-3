From: "ORESoftware" <ORESoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cron does not execute /etc/crontab
Date: Mon, 08 Jul 2019 23:23:38 +0000
Message-ID: <15373.c509427709@nixpkgs.nixlore.dev>
In-Reply-To: <15373@nixpkgs.nixlore.dev>
References: <15373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15373#issuecomment-509427709
X-GitHub-Login: ORESoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question for nixos ppl, is this enough to schedule cron jobs:

```
  # Enable cron service
  services.cron = {
    enable = true;
    systemCronJobs = [
      "*/30 * * * *      root    date >> /tmp/cron.log"
    ];
  };
```

I put the above in /etc/nixos/configuration.nix, will cron jobs start happening every 30 minutes now?

Or do I need to do more?
