From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: konsole is slow to start, stats too many icons
Date: Fri, 08 Nov 2019 09:25:53 +0000
Message-ID: <67691.c551453053@nixpkgs.nixlore.dev>
In-Reply-To: <67691@nixpkgs.nixlore.dev>
References: <67691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67691#issuecomment-551453053
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see the problem, I was using konsole to start another konsole, and `XDG_DATA_DIRS` becomes longer each time.

I am now using this workaround in `~/.zshrc` to remove duplicate entries and keep konsole down to 31533 stats for icon files:

```
# Remove duplicate entries from XDG_DATA_DIRS to work around
# https://github.com/NixOS/nixpkgs/issues/67691
export XDG_DATA_DIRS=$(echo $XDG_DATA_DIRS | tr ':' '\n' | sort -u | tr '\n' ':' | sed -r 's/(^:|:$)//g')
```
