From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-locatedb.service cannot create /var/cache
Date: Sun, 17 Apr 2016 19:44:28 +0000
Message-ID: <14132.c211096532@nixpkgs.nixlore.dev>
In-Reply-To: <14132@nixpkgs.nixlore.dev>
References: <14132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14132#issuecomment-211096532
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I wanted to write: 

`This was the only reason I upgraded to 16.03. Thank you.`

However, this is still not fixed: 

`locate a`

returns (after a call to `updatedb` (which has exit status 0))

```
locate: `/var/cache/locatedb': No such file or directory
```

So, this is _not_ fixed in 16.03. Please reopen. If `updatedb` is not meant to be callable as root, then `updatedb` should be a wrapper of some kind which would say 

```
updatedb is not a supported command in NixOS.
```

However, I think pretty much anyone with some Linux experience wants to be able to easily build a new index when they want and `updatedb` has historically been the UI/API to do that. Changing that, if that was the intention, is a rather ill-conceived idea.
