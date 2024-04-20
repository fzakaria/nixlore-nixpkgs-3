From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cal --color doesn't show any colours
Date: Sat, 20 Apr 2024 03:41:49 +0000
Message-ID: <15616.c2067535720@nixpkgs.nixlore.dev>
In-Reply-To: <15616@nixpkgs.nixlore.dev>
References: <15616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15616#issuecomment-2067535720
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT, the problem (as of 8 years later) is even simpler: `util-linux` doesn't ship with color profiles for `cal`.

Grepping for the logical color names in the repo yields no result related to colors.

Following the manual example, `cal` will have color, and even color without providing `--color`.

```
       For example:

          echo -e 'weekend 35\ntoday 1;41\nheader yellow' > $HOME/.config/terminal-colors.d/cal.scheme
```

(You may need to `mkdir -p $HOME/.config/terminal-colors.d/` beforehand...) (The instructions will break if your homedir has spaces in any of its components... but you would know already...)

So AFAICT, nothing to fix.

If anyone else has issues with `cal --color` not showing any colors, feel free to open a new issue referencing this issue. Please also provide as many details as possible regarding the topic as described in this issue.
