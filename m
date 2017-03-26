From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email: init at 3.9
Date: Sun, 26 Mar 2017 00:36:35 +0000
Message-ID: <24330.c289249642@nixpkgs.nixlore.dev>
In-Reply-To: <24330@nixpkgs.nixlore.dev>
References: <24330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24330#issuecomment-289249642
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah right. maybe I should just leave it unpatched and let the user
> configure it themselves? My idea here was to have something working out
> of the box for nixos users...

Right, yes. But then just `sendmail` would be best I think. Maybe check if the program uses a call that resolves `PATH`.

Best in class would be

```
sendmail ? null, … }:
```

and use that or `"sendmail"` if `null`. Then the module can just add an option for that.
