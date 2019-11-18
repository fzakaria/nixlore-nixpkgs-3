From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add checkConfig
Date: Mon, 18 Nov 2019 14:28:17 +0000
Message-ID: <73534.c555038344@nixpkgs.nixlore.dev>
In-Reply-To: <73534@nixpkgs.nixlore.dev>
References: <73534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73534#issuecomment-555038344
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only really found nix.checkConfig, which is a nicer name for the same thing.

I agree it's nicer. If we do choose to add a new option (which I'm still unsure of), perhaps it'd be better phrased as:

```
checkConfig = mkOption {
    type = types.bool;
    default = true;
    description = ...
}
```

I think this is easier to read, since it's shorter and phrased positively.

If we did that, I don't think we should call promtool if checkConfig = false, since:
* it isn't reasonable to expect users to check the promtool output and manually filter the errors they know are okay.
* this makes our Nix config unnecessarily complex, for little gain.

Users who want promtool checking, but have to disable it because it doesn't quite work for them should continue to work with upstream on resolving prometheus/prometheus#5222 .
