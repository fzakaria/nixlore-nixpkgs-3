From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Very strange behavior of fetchpatch
Date: Fri, 19 Jan 2018 14:27:29 +0000
Message-ID: <34046.c358980295@nixpkgs.nixlore.dev>
In-Reply-To: <34046@nixpkgs.nixlore.dev>
References: <34046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34046#issuecomment-358980295
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting confused now. If I manually fetch that patch, then run it through this on both sides:

```
lsdiff 2ab73f10be7069c9412e853d2d0caf29bd624012.patch | sort -u | sed -e 's/[*?]/\\&/g' | xargs -I{} filterdiff --include={} --strip=0 --clean 2ab73f10be7069c9412e853d2d0caf29bd624012.patch | shasum
```

I get the same hash out of it: aa85b2b0c6d5e73920db6e6180087914f556a92f

I think that's the meat of fetchpatch, right?
