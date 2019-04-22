From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Mon, 22 Apr 2019 16:31:31 +0000
Message-ID: <57608.c485467871@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#issuecomment-485467871
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest this change about above issue and a new flag for better compatibility (I have no opinion whether syslog should be in the list of features or not, but it should definitely be supported)
```patch
118a119
>         ++ [ "-Dsyslog=enabled" ]
122c123
<           "-Dsystemd_system_unit_dir=$(out)/etc/systemd/system";
---
>           "-Dsystemd_system_unit_dir=etc/systemd/system";
```
Also, 0.21.7 is released now
