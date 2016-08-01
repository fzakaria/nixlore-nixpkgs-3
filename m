From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate lesstif: port motif to darwin and switch texlive to motif
Date: Mon, 01 Aug 2016 12:51:41 +0000
Message-ID: <17359.c236571757@nixpkgs.nixlore.dev>
In-Reply-To: <17359@nixpkgs.nixlore.dev>
References: <17359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17359#issuecomment-236571757
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The "change to motif" part is the easier one, I think.

I'm not sure which texlive package depends on motif. `texlive-bin-2014.20140926.35254/texk/xdvik/LESSTIF-BUGS` suggests to me we should at least try:

```
texlive.combine { inherit (texlive) scheme-full scheme-gust xdvi; }
texlive.combine { inherit (texlive) scheme-full scheme-gust seetexk; }
texlive.combine { inherit (texlive) scheme-full scheme-gust xetexko; }
texlive.combine { inherit (texlive) scheme-full scheme-gust luatexko; }
```

As https://nixos.org/wiki/TexLive_HOWTO explains. However, https://github.com/NixOS/nixpkgs/pull/17347 is probably holding us back on the first one.

Anyhow, even if I was sure this was all there is to it and that there's no need to get the texlive maintainers involved right up until PR time, I'd still prefer to at least wait until everything else is committed to master. Maybe even unstable...

Still, if you'd like, nothing is stopping you from running with this.

(EDIT) Admittedly, texlive-new is configured with "--without-x" so no one will even notice this change...
