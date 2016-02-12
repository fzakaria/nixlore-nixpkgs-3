From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of chromium-source
Date: Fri, 12 Feb 2016 20:05:37 +0000
Message-ID: <12794.c183469739@nixpkgs.nixlore.dev>
In-Reply-To: <12794@nixpkgs.nixlore.dev>
References: <12794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12794#issuecomment-183469739
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
I don't think you can re-use chromium-source for this, as Qt uses a rather heavily modified version of the source.
```

Great point.
I will add too that even if it was vanilla, chrome source moves far too quickly to be a dependency of a qt component.
QtWebEngine is; I suspect using their own fork of the blink fork of webcore (webkit.) https://en.wikipedia.org/wiki/Blink_(web_engine)
If we look at the chromium release schedule https://www.chromium.org/developers/calendar they are trying to hit a release almost every month.
If someone is _quick_ (Before 19th of this month) they could apply for a gsoc https://summerofcode.withgoogle.com/ to possibly get this chromium work done (worth a try?)
