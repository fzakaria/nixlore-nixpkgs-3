From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enlightenment and terminology can't find evas's generic loaders
Date: Sat, 16 Jul 2016 17:05:09 +0000
Message-ID: <16541.c233140225@nixpkgs.nixlore.dev>
In-Reply-To: <16541@nixpkgs.nixlore.dev>
References: <16541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16541#issuecomment-233140225
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't keep up with the compilation duration and had to give up. But I concluded that following the order mentioned in the [release site](https://www.enlightenment.org/download) should work:

```
 When compiling from source, build in this order:

    efl

    The following then only if using releases of 1.17 or before (GIT no longer needs these).

    elementary
    emotion_generic_players
    evas_generic_loaders

Then any further applications or tools (in any order now) such as:

    enlightenment
    terminology
    rage
    etc
```

So, _efl-unwrapped_ first.

Followed by _elementary-unwrapped_ depending on it.

Combine both using that geany-with-vte trick as a single store dir called _efl-elementary-unwrapped_. And then build _emotion_generic_players-unwrapped_ and _evas_generic_loaders-unwrapped_ depending on that.

Now combine everything as _efl-elementary-emotion-evas-wrapped_ and build enlightenment, terminology and rage depending on that.

Well, it's just cheap talk seeing how I couldn't even compile the EFL under 5hours with my potato... But if I could I would just have sorted it myself and wouldn't have bothered with opening an issue to being with ;)

Edit: fixed mobile induced typos
