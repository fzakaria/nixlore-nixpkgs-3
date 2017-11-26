From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: increase LimitNOFILE to recommended value
Date: Sun, 26 Nov 2017 22:02:55 +0000
Message-ID: <32085.c347042109@nixpkgs.nixlore.dev>
In-Reply-To: <32085@nixpkgs.nixlore.dev>
References: <32085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32085#issuecomment-347042109
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When i execute `testparm` as root, the warning still appears, but when i add it as `ExecStartPre` for the services, it is fixed.

```
      serviceConfig = {
        ExecStartPre = "/run/current-system/sw/bin/testparm";
        ...
```
