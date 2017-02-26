From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.2.0 -> 1.3.0
Date: Sun, 26 Feb 2017 21:37:39 +0000
Message-ID: <23215.c282589777@nixpkgs.nixlore.dev>
In-Reply-To: <23215@nixpkgs.nixlore.dev>
References: <23215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23215#issuecomment-282589777
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 So `strace` was a good idea. Towards the end I see something like:
```
read(3, "......  External CA Root .....")
```

followed by some writes. Now if only I could somehow inject calls to read out the contents of `/etc/resolv.conf` somewhere in between ;-}

Guess at this point I should start looking at the source.
