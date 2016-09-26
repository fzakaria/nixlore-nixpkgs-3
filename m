From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop suspends again incorrectly after opening the lid
Date: Mon, 26 Sep 2016 17:12:38 +0000
Message-ID: <18981.c249633957@nixpkgs.nixlore.dev>
In-Reply-To: <18981@nixpkgs.nixlore.dev>
References: <18981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18981#issuecomment-249633957
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is a kernel or hardware problem. You only need: 

```
sudo nixos-rebuild switch -K
```

systemd-logind should be restarted after this change.
Otherwise `systemctl restart systemd-logind` definitely should do the job.

Is this maybe related to: https://github.com/systemd/systemd/issues/2807 ?
I mean this is no the same hardware. But it could be similar in this case.
