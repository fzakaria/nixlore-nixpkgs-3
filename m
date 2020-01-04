From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dont use nogroup for networkd, resolved and timesyncd
Date: Sat, 04 Jan 2020 09:17:53 +0000
Message-ID: <74084.c570769864@nixpkgs.nixlore.dev>
In-Reply-To: <74084@nixpkgs.nixlore.dev>
References: <74084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74084#issuecomment-570769864
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a consequence of this PR, I seem to now have a `resolved` user at id 1001, overlapping with a normal user account:
```
mathijs:x:1001:100:Mathijs Kwik:/home/mathijs:/run/current-system/sw/bin/zsh
resolved:x:1001:153::/var/empty:/run/current-system/sw/bin/nologin
```

I'm using `users.mutableUsers = false`.
