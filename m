From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Sun, 30 Jun 2019 12:45:23 +0000
Message-ID: <60219.c507033415@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#issuecomment-507033415
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am planning to deprecate the `activationDelay` option as its implementation is a bit confusing, and it can better be replaced with systemd dependencies instead of waiting for an arbitrary time. (e.g. what happens if the time passes, but whatever script you run during the delay didn't finish??).   It is currently implemented by calling `systemctl start` in a `postRun` which requires `PermissisionStartOnly` which I want to get rid of because it is deprecated


I think a good replacement instead would be to create a  `acme-wait-dns-published.service`   yourself ,, similar to `network-wait-online.service` which busyloops until a condition is met and then do:

```
# acme-wait-dns-published.service
RequiredBy=acme-${cert}.service
After=acme-${cert}.service
```

This way, the delay isn't an arbitrary number, but mandated by the script that you use to publish to `DANE/TLSA`. 
and it greatly simplifies the letsencrypt activation logic, which is now hard to follow.

See https://github.com/NixOS/nixpkgs/commit/e70d293b6b5f236d69d559ccccdafba19c6d29c3#commitcomment-34131909 for context
