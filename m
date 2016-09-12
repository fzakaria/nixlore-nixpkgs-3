From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting unFree for overriden, pinned packages
Date: Mon, 12 Sep 2016 08:10:43 +0000
Message-ID: <18527.c246277499@nixpkgs.nixlore.dev>
In-Reply-To: <18527@nixpkgs.nixlore.dev>
References: <18527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18527#issuecomment-246277499
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have even tried to do a nasty hack, by trying to override the package license:

```
  idea = pinnedPkgs.idea // {
  idea-ultimate = pinnedPkgs.lib.overrideDerivation pinnedPkgs.idea.idea-ultimate (attrs: attrs // {
    license = pinnedPkgs.stdenv.lib.licenses.asl20;
  });
```

The error message stays the same, though :confused:
