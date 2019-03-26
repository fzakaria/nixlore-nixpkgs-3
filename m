From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc: Add chromecast support
Date: Tue, 26 Mar 2019 23:01:16 +0000
Message-ID: <58365.c476886289@nixpkgs.nixlore.dev>
In-Reply-To: <58365@nixpkgs.nixlore.dev>
References: <58365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58365#issuecomment-476886289
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spencerjanssen Ah, now it builds, and I can see the relevant chromecast features, but it's still not finding the chromecast. Thank you!

```
...
[00007faaac5d5b50] main probe debug: looking for renderer probe module matching "any": 0 candidates
[00007faaac5d5b50] main probe debug: no renderer probe modules
```

Sounds like that happens when microdns is not available. I tried adding nssmdns to the derivation but that didn't do the trick. `avahi.nssmdns` is enabled. Hmmmm.
