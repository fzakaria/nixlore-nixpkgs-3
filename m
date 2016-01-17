From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex: Incorrect permissions on initial setup
Date: Sun, 17 Jan 2016 11:11:29 +0000
Message-ID: <12422.c172314460@nixpkgs.nixlore.dev>
In-Reply-To: <12422@nixpkgs.nixlore.dev>
References: <12422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12422#issuecomment-172314460
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a look into the service definition. Everything seems to be ok there.

```
    test -d "${cfg.dataDir}" || {
      echo "Creating initial Plex data directory in \"${cfg.dataDir}\"."
      mkdir -p "${cfg.dataDir}"
      chown -R ${cfg.user}:${cfg.group} "${cfg.dataDir}"
    }
```

I will try to reproduce your error later.
