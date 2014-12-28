From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd journal is no longer readable by users in "systemd-journal" group
Date: Sun, 28 Dec 2014 13:30:17 +0000
Message-ID: <2865.c68207088@nixpkgs.nixlore.dev>
In-Reply-To: <2865@nixpkgs.nixlore.dev>
References: <2865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2865#issuecomment-68207088
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking in systemd source, specifically `tmpfiles.d/systemd.conf.m4`:

```
[...]
z /var/log/journal/%m 2755 root systemd-journal - -
```

Is that somehow not run on NixOS?
