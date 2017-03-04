From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python packages installing absolute paths to $out/lib/python-xxx/site-packages
Date: Sat, 04 Mar 2017 07:27:26 +0000
Message-ID: <23438.c284134324@nixpkgs.nixlore.dev>
In-Reply-To: <23438@nixpkgs.nixlore.dev>
References: <23438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23438#issuecomment-284134324
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be "bad" if we fix `sys.real_prefix` to return the same value as `sys.prefix`? Of course, that would "break" the test these packages use to determine whether they'e in a `virtualenv`. Note that `sys.real_prefix` was removed in Python 3.x
