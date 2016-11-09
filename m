From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslog-ng: make sure the service activates
Date: Wed, 09 Nov 2016 19:27:40 +0000
Message-ID: <20211.c259502923@nixpkgs.nixlore.dev>
In-Reply-To: <20211@nixpkgs.nixlore.dev>
References: <20211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20211#issuecomment-259502923
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause of this is that syslog-ng doesn't find systemd anymore so it can notify systemd on startup. From the configure output:

```
checking for libsystemd_daemon... no
```
