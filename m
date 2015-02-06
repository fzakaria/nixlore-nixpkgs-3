From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added mdp-0.93
Date: Fri, 06 Feb 2015 02:22:25 +0000
Message-ID: <6185.c73172116@nixpkgs.nixlore.dev>
In-Reply-To: <6185@nixpkgs.nixlore.dev>
References: <6185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6185#issuecomment-73172116
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See above. Chromium + github are horrible here atm. Sorry.

FWIW:

```
nckx@dm1 ~/Hacking/nixpkgs $ grep -r 'makeFlags = ' pkgs/ | grep '$(out)' | wc -l
117
nckx@dm1 ~/Hacking/nixpkgs $ grep -r 'makeFlags = ' pkgs/ | grep '$out' | wc -l
11
nckx@dm1 ~/Hacking/nixpkgs $ grep -r 'makeFlags = ' pkgs/ | grep '\[' | wc -l
194
nckx@dm1 ~/Hacking/nixpkgs $ grep -r 'makeFlags = ' pkgs/ | grep -v '\[' | wc -l
223
```

I'll certainly pay attention to that in future, but the tree is almost maliciously inconsistent about such things.
