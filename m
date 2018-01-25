From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideAttrs and overlays don't play well together (overrides get invoked twice)
Date: Thu, 25 Jan 2018 23:45:00 +0000
Message-ID: <34086.c360638559@nixpkgs.nixlore.dev>
In-Reply-To: <34086@nixpkgs.nixlore.dev>
References: <34086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34086#issuecomment-360638559
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea what might be wrong here.  From my point of view the only way this could happen is if the overlay is listed twice, or included twice.

Trying locally with an old version of Nixpkgs does not reproduce the issue:
```
trace: file loaded
trace: overlay invoked
"echo"
```

But I can reproduce it with a recent master of Nixpkgs:
```
trace: file loaded
trace: overlay invoked
trace: overlay invoked
"echo"
```

So, I confirm that this is a regression in Nixpkgs, which is not the expected behaviour.
