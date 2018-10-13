From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: disallow cc in perl
Date: Sat, 13 Oct 2018 17:00:20 +0000
Message-ID: <47207.c429557831@nixpkgs.nixlore.dev>
In-Reply-To: <47207@nixpkgs.nixlore.dev>
References: <47207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47207#issuecomment-429557831
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I see you added *port to stable*, I don't see any backport.

```
~/tmp/nixpkgs/nixpkgs $ git log master --format='%H %an' --grep="disallow reference to cc" | wc -l
1
~/tmp/nixpkgs/nixpkgs $ git log release-18.09 --format='%H %an' --grep="disallow reference to cc" | wc -l
0
~/tmp/nixpkgs/nixpkgs $ git log staging-18.09 --format='%H %an' --grep="disallow reference to cc" | wc -l
0
```

I'm assuming this would first go through staging-18.09 right? Should this be scheduled not to conflict with the existing stuff in staging-18.09?
