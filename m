From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.5.3 -> 2.6.1
Date: Sat, 10 Jun 2017 16:44:20 +0000
Message-ID: <24577.c307576494@nixpkgs.nixlore.dev>
In-Reply-To: <24577@nixpkgs.nixlore.dev>
References: <24577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24577#issuecomment-307576494
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried gqrx-2.6.1 again. Ran it through strace and found

```
stat(":/icons/icons/play.svg", 0x7ffd14947070) = -1 ENOENT (No such file or directory)
```

(and many more similar)

This looks wrong to me. I think the ```:/path/to/thing``` pattern is supposed to be resolved in Qt internal resource handling, and not hit the filesystem at all. gqrx-2.5.3 on master does not have those.
