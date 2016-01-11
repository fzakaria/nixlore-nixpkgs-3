From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: Improve startup performance
Date: Mon, 11 Jan 2016 11:28:22 +0000
Message-ID: <12321.c170513434@nixpkgs.nixlore.dev>
In-Reply-To: <12321@nixpkgs.nixlore.dev>
References: <12321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12321#issuecomment-170513434
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the shell loop altogether

```
fc-list : file | sed "s@/[^/]*: @@" | sort -u
```

saves another 20% though, and is shorter. Not _rigorously_ tested but produced the same results for me.

(Tiny, diminishing returns & all that, but hey. :o)
