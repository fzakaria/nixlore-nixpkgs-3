From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nox-review wip" fails with "_gdbm.error: Malformed database file header"
Date: Fri, 26 Oct 2018 10:28:28 +0000
Message-ID: <48878.c433363779@nixpkgs.nixlore.dev>
In-Reply-To: <48878@nixpkgs.nixlore.dev>
References: <48878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48878#issuecomment-433363779
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that worked:
```bash
rm /tmp/nox.dbm.${USER}
```

I guess `nox` could attempt that itself or at least give a hint, but that'd probably be more of a feature request for https://github.com/madjar/nox, so I'm closing this bug report.
