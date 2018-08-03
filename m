From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: make systemd create /run directory for us
Date: Fri, 03 Aug 2018 12:52:09 +0000
Message-ID: <44392.c410243916@nixpkgs.nixlore.dev>
In-Reply-To: <44392@nixpkgs.nixlore.dev>
References: <44392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44392#issuecomment-410243916
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar you mean something like:

```
systemd.tmpfiles.rules = [ "d /run/carbon-cache 0700 graphite graphite -" ];
```

how is that more declarative than using `RuntimeDirectory = "carbon-cache"`? Isn't  [RuntimeDirectory](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=) exactly made for this purpose?
