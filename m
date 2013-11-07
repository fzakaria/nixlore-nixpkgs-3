From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Thu, 07 Nov 2013 09:56:54 +0000
Message-ID: <1157.c27950042@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27950042
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that this build won't succeed as long as ./configure says

```
checking Mac OS X deployment target... configure: error: Unknown deployment target 10.5
```

I'm not sure why it won't accept that deployment target. Maybe someone else knows?

Anyway, `/usr/bin` is not in `$PATH` when those builds are run. This is why `xcodebuild` cannot be found. I'm not sure whether this is an issue; I have no idea what xcodebuild is, I'm afraid.
