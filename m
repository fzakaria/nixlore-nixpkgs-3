From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: compiling with ghcjsHEAD produces huge amount of files.
Date: Wed, 10 May 2017 15:01:13 +0000
Message-ID: <25595.c300510355@nixpkgs.nixlore.dev>
In-Reply-To: <25595@nixpkgs.nixlore.dev>
References: <25595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25595#issuecomment-300510355
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a stripped down example that triggers the problem my end to https://github.com/pbogdan/nix-issue-25595. And this is what I used when running git bisect to get a quick count of `-with-packages`:

```
$ nix-env -i -A frontend -f .--dry-run --argstr compiler ghcjsHEAD 2>&1 | grep with-packages| wc -l
```

I could try and minimise it further if needed.

Let me know if that helps or if you can't reproduce your end.
