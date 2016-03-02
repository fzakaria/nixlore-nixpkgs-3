From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice crashes when trying to open or save file
Date: Wed, 02 Mar 2016 21:14:54 +0000
Message-ID: <13452.c191433676@nixpkgs.nixlore.dev>
In-Reply-To: <13452@nixpkgs.nixlore.dev>
References: <13452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13452#issuecomment-191433676
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I'm using unstable channel, which is upgraded daily by `nix-upgrade` service. So, what else I should do to acquire the same hash of LO like you're using?

So we again have channel not updating for more than 2 days (the earliest
non-aborted post-fix build was 2 days ago)? Pity.

```
nix-store -r /nix/store/wn6q6axpr6frk9mwwvwnxg5m9zizcwgs-libreoffice-5.1.0.3 --indirect --add-root /path/to/lo-symlink
/path/to/lo-symlink/bin/libreoffice
```

should be the way that works regardless of how you install the rest of the packages.
