From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: use machinectl poweroff
Date: Tue, 07 Jan 2020 13:13:58 +0000
Message-ID: <76719.c571580481@nixpkgs.nixlore.dev>
In-Reply-To: <76719@nixpkgs.nixlore.dev>
References: <76719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76719#issuecomment-571580481
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm probably missing something, but why we wouldn't use the same configuration as in the [upstream service file](https://github.com/systemd/systemd/blob/b6cea5496a20773cfccb06642fd146f184b5c0d8/units/systemd-nspawn%40.service.in#L22-L23)?

```
KillMode=mixed
Type=notify
```

From my basic tests, the shutdown process seems the same.
