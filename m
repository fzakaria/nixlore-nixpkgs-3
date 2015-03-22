From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding mount options for swap
Date: Sun, 22 Mar 2015 23:20:58 +0000
Message-ID: <6603.c84732092@nixpkgs.nixlore.dev>
In-Reply-To: <6603@nixpkgs.nixlore.dev>
References: <6603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6603#issuecomment-84732092
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GCerar: you may do it like this:

```
fileSystems =
{
  "swap" = {label = "swap"; fsType = "swap"; mountPoint = "none"; options = "defaults,discard";}
}
```

even though, i didn't test it, but using `mountPoint` like this should work

regards, iker
