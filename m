From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Liferea 1.10.6 [revised pull request]
Date: Tue, 11 Mar 2014 15:11:16 +0000
Message-ID: <1906.c37306495@nixpkgs.nixlore.dev>
In-Reply-To: <1906@nixpkgs.nixlore.dev>
References: <1906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1906#issuecomment-37306495
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found a related issue reported at http://sourceforge.net/p/liferea/bugs/1042. There the conclusion is that the cause of the problem is with `libsoup`. Running `liferea` with the command line

```
liferea --debug-update --debug-net --debug-parsing --debug-verbose
```

and looking at the messages output in the console reveals that fetching the feed at http://planet.gnome.org/atom.xml for instance fails with code 6 in `libsoup`. According to https://developer.gnome.org/libsoup/unstable/libsoup-2.4-soup-status.html this is related to SSL.
So I think there is some problems with the `libsoup` package and ssl.
