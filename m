From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Start after network target
Date: Mon, 25 Dec 2017 15:38:52 +0000
Message-ID: <33035.c353876453@nixpkgs.nixlore.dev>
In-Reply-To: <33035@nixpkgs.nixlore.dev>
References: <33035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33035#issuecomment-353876453
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the record:
The solution proposed here should be ok for static ips configured via `networking.interfaces`. Otherwise having a `.socket` unit is a more robust solution using the `FreeBind` options:

```
cat /etc/systemd/system/sshd.socket
[Socket]
ListenStream=1984
Accept=yes
FreeBind=true
ReusePort=yes
```
