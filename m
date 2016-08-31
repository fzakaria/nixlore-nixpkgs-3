From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timesyncd on 16.03
Date: Wed, 31 Aug 2016 18:45:33 +0000
Message-ID: <16894.c243861570@nixpkgs.nixlore.dev>
In-Reply-To: <16894@nixpkgs.nixlore.dev>
References: <16894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16894#issuecomment-243861570
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from the `/etc/localtime should be symbolic link […]` message I also see this in my journal:

```
Failed to determine whether NTP is enabled: Too many levels of symbolic links
```

To me it looks like the latter is the critical point of failure.

UPDATE: This seems to be the case indeed:
https://github.com/systemd/systemd/blob/5e0bb1a6287387f179540895e43647a0baa8c724/src/timedate/timedated.c#L733

UPDATE 2: Also note that this is not a bug of `systemd-timesyncd` but rather of `systemd-timedated`. The former runs perfectly fine here. It is only the latter which exits.
