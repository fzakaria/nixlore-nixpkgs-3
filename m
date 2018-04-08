From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dfhack doesn't put its binaries on the `$PATH`
Date: Sun, 08 Apr 2018 12:25:24 +0000
Message-ID: <38307.c379546474@nixpkgs.nixlore.dev>
In-Reply-To: <38307@nixpkgs.nixlore.dev>
References: <38307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38307#issuecomment-379546474
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's because of my mistake. It should be like this:

```
environment.systemPackages = [ (dwarf-fortress.override { enableDFHack = true; }) ];
```

Operation priorities!
