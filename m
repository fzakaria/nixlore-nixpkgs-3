From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL extension packaging could be improved
Date: Mon, 09 Apr 2018 16:43:04 +0000
Message-ID: <38616.c379816951@nixpkgs.nixlore.dev>
In-Reply-To: <38616@nixpkgs.nixlore.dev>
References: <38616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38616#issuecomment-379816951
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They might have to be changes to always use the latest available client library (10.x instead of 9.6), even if the running server is 9.x

I personally don't see this as much of an issue. Picking a stable variant (more or less arbitrarily, I admit) and setting it as the default `postgres` attribute and letting libraries link against its chosen `libpq` is fine, IMO. AFAIK, the PostgreSQL protocol is very stable, and while not all clients support every feature, it doesn't just go and break things randomly. Unless a package *explicitly* requires a newer version, or it requires it for a feature that cannot be worked around (which would be an issue *anyway* since if the feature was mandatory, it wouldn't work against older postgres, e.g. SCRAM authoentication), I see no need to override all uses of `postgresql` (or whatever) to the latest version.

> If #22653 is not relevant as of today, then it might be closed and "mkdir -p $out/bin" removed from other extensions too

There is this and the related #38469 I want to look into... The extension is in a state of some disarray and it's rather surprising it's gone on this long. (My indications seem to tell me almost nobody uses anything except postgis, honestly, or at least they always use it, which has masked related issues)
