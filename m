From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Add gotty
Date: Fri, 18 Sep 2015 19:10:21 +0000
Message-ID: <9923.c141538739@nixpkgs.nixlore.dev>
In-Reply-To: <9923@nixpkgs.nixlore.dev>
References: <9923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9923#issuecomment-141538739
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're missing a

```
    postInstall = ''
      mkdir $out/bin
      cp go/bin/gotty $out/bin/gotty
    '';
```

In your gotty expression. You might want to recheck the others as well.
