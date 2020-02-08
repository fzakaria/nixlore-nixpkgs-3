From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Sat, 08 Feb 2020 20:33:55 +0000
Message-ID: <79370.c583774230@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-583774230
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to do the filtering in `filterDtbs`? Something like:

```
filterDtbs = {
  name = "...";
  compatible = "...";
}
```

And then only copying based on `fdtget` output?


Pros:
- Lets you avoid errors on applying overlays to device-trees you don't mean to
- Gives explicit errors when overlays unexpectedly don't apply due to compatibility

Cons:
- Need to specify compatibility twice (once in overlay, once in nixpkgs)
- Doesn't work if you have multiple overlays that are meant to apply to distinct subsets of your .dtb collection. I'm not sure if this is a common use-case?

I'm not 100% opposed to the current solution, it is very flexible.
