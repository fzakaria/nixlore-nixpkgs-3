From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmit: add missing mesa dependency
Date: Sun, 30 Aug 2015 18:15:38 +0000
Message-ID: <9560.c136165709@nixpkgs.nixlore.dev>
In-Reply-To: <9560@nixpkgs.nixlore.dev>
References: <9560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9560#issuecomment-136165709
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dfoxfranke: did this failure occur before and/or after 06ed82677a84fae47f0ab87b89519ea1792af346?

Nothing in fmit depends on mesa directly, so this seems like something that should be fixed in Qt. To quote the above commit:

```
mesa is already in the closure of Qt [...]
```

so it should be a simple fix.
