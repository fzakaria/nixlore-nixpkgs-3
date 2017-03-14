From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=C2=ABNightly_52.0=C2=BB_as_provided_by_the_`firefox`_packa?= =?utf-8?q?ge_crashes_on_master?=
Date: Tue, 14 Mar 2017 03:56:10 +0000
Message-ID: <23857.c286315252@nixpkgs.nixlore.dev>
In-Reply-To: <23857@nixpkgs.nixlore.dev>
References: <23857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23857#issuecomment-286315252
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected it, but all I got was:

> There are only 'skip'ped commits left to test.
> The first bad commit could be any of:
> 264b69c973b9724b64fb908e645788d1e9ffa905
> e50203bfde29065fd7d1f047d9e3797f5c302b76
> 8e4513f8b4f84f35de3107cdf766f914d214f6d3
> feab711f84f32ff92978b971585026ed247e3a98
> a24aaae60252b8c383bdf480858c724c4b38c3b6
> b05dc8d4bfd946c83c2fb08fc113c0e7f29f8bce
> 09c7601c204016c8ecdefd474f721fb841e834df
> We cannot bisect more!

As far as I could tell, the skipped ones were all broken due to #23843.  I started bisect with e5e1bdca538cb2b8c0e1b184b4acb33649ad3270 as a good commit.
