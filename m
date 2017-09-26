From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromBitbucket: url split in two when there is a space in rev
Date: Tue, 26 Sep 2017 08:32:20 +0000
Message-ID: <29733.c332126446@nixpkgs.nixlore.dev>
In-Reply-To: <29733@nixpkgs.nixlore.dev>
References: <29733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29733#issuecomment-332126446
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then it should also be quoted at [line 126](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/builder.sh#L126).
But I'm not sure if that works fine if there are really multiple urls.
Also, this leads to another error:
```
trying  https://bitbucket.org/maproom/qmapshack/get/V 1.9.1.tar.gz
curl: (1) Protocol " https" not supported or disabled in libcurl
```
Because of the line `urls2="$urls2 $url"` the url now seems to contain a space at the front.

PS: I've been able to circumvent the problem by using `rev = "V%20${version}";`.
