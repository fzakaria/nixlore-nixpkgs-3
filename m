From: "insaner" <insaner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: No such file or directory
Date: Fri, 30 Oct 2020 10:53:29 +0000
Message-ID: <44307.c719483661@nixpkgs.nixlore.dev>
In-Reply-To: <44307@nixpkgs.nixlore.dev>
References: <44307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44307#issuecomment-719483661
X-GitHub-Login: insaner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this issue via a search when facing the same issue on Fedora 30 x86_64.

Solution for me was to edit `/etc/systemd/system/teamviewerd.service` and **comment out** the line that says:

`PIDFile = /run/teamviewerd.pid` 

So it reads:

`# PIDFile = /run/teamviewerd.pid`

(or whatever `PIDFile` it specifies)

then run:

```
systemctl daemon-reload
systemctl start teamviewerd
systemctl status teamviewerd
```
