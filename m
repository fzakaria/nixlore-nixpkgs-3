From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Fri, 11 Oct 2019 12:31:58 +0000
Message-ID: <69559.c541045007@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-541045007
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My comments must be confusing.. Actually, now I see that while writing that previous comment, I haven't mentioned that I've also tried installing to my user environment `nixpkgs.gtk3`. Hence the workaround is:

```
nix-env -iA nixpkgs.gtk3
```

Firefox loads libraries dynamically and somehow it could found gtk3's printbackends only when gtk3 was explicitly installed in my user environment. That's why Firefox didn't even need a restart.

**Upgrading gtk3 or cups shouldn't make a difference.** I'll edit my previous comment according to this new discovery.

-------------

The question is, why doesn't Firefox find the gtk3's printbackends? This is one of those issues that would have never appear in a "Normal" [FHS](https://en.wikipedia.org/wiki/Filesystem_Hierarchy_Standard) compatible distribution..

ccing @eelco @andir and @vcunat as you are the maintainers of Firefox and Evince - our example / showcase GTK3 based programs.

Our task:

Make these GTK applications (by wrapping / patching them) find GTK's printbackends.
