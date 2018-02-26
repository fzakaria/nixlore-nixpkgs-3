From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_udisks2:_2.1.6_=E2=86=92_2.7.6?=
Date: Mon, 26 Feb 2018 05:46:14 +0000
Message-ID: <35551.c368396615@nixpkgs.nixlore.dev>
In-Reply-To: <35551@nixpkgs.nixlore.dev>
References: <35551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35551#issuecomment-368396615
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Your commit worked great, except that you forgot to add `dosfstools` to the `PATH`. I added it and changed it back to `force-path.patch`, and was able to successfully format a flash drive. You should be able to cherry-pick `jtojnar/udisks2-2.7.6` onto `flokli/udisks^`.

We will need to carefully inspect if we caught all the offenders, including `libblockdev` ones.
