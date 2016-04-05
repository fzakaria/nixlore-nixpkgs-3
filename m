From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd.service clutters /tmp and /var/tmp with junk
Date: Tue, 05 Apr 2016 08:58:37 +0000
Message-ID: <10054.c205720544@nixpkgs.nixlore.dev>
In-Reply-To: <10054@nixpkgs.nixlore.dev>
References: <10054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10054#issuecomment-205720544
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. My `configuration.nix` now says 

```
  systemd.tmpfiles.rules = [
    "R /tmp/systemd-private-*"
    "R /var/tmp/systemd-private-*"
  ];
```

..., which feels like a pretty good solution for this issue.
