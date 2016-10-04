From: "kvz" <kvz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smokeping: init at 2.6.11
Date: Tue, 04 Oct 2016 14:43:43 +0000
Message-ID: <17090.c251409096@nixpkgs.nixlore.dev>
In-Reply-To: <17090@nixpkgs.nixlore.dev>
References: <17090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17090#issuecomment-251409096
X-GitHub-Login: kvz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @cransom thanks so much for this! Already profiting from it.

I have two questions about this. I'd like to run smokeping with `--static=/var/lib/smokeping/cache` so that my existing Nginx can serve its cache directory, rather than having an added `thttpd` serving cgi. I ran into some problems trying to overwrite `systemd.services.smokeping.script` as I don't think I have access to the `configPath` from outside your derivative, correct? I suppose the job would then also need to be changed to a one-off per minute kinda thing. Not sure what the best route would be. Currently hacking around this via

```
  services.cron = {
    enable = true;
    systemCronJobs = [
      "* * * * * smokeping /var/lib/smokeping-one-off.sh 2>&1 |logger --tag smokeping"
    ];
  };
```

but i'm just as disgusted by this as you likely are (and you haven't even seen what unholiness is going on in that bash script).

Second question, the `Curl` probe is working for me, but the `FPing` probe not so much. It's reporting: `### assuming you are using an fping copy reporting in milliseconds`. Any idea?

I hope you don't mind me reaching you here, I could not find an email address from you via your GH profile.
