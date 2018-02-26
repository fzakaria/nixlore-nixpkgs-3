From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable cgroup accounting
Date: Mon, 26 Feb 2018 10:58:20 +0000
Message-ID: <29095.c368463984@nixpkgs.nixlore.dev>
In-Reply-To: <29095@nixpkgs.nixlore.dev>
References: <29095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29095#issuecomment-368463984
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you can set this with:

```
systemd.extraConfig = ''
  DefaultCPUAccounting=yes
  DefaultIOAccounting=yes
  DefaultBlockIOAccounting=yes
  DefaultMemoryAccounting=yes
  DefaultTasksAccounting=yes
'';
```

And maybe also:
```
boot.kernelParams = [ "cgroup_enable=memory" "swapaccount=1" ];
```

(ideas from [here](https://github.com/firehol/netdata/wiki/monitoring-systemd-services))
