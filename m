From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Coq: Homotopy Type Theory
Date: Fri, 22 Sep 2017 03:47:20 +0000
Message-ID: <29653.c331342799@nixpkgs.nixlore.dev>
In-Reply-To: <29653@nixpkgs.nixlore.dev>
References: <29653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29653#issuecomment-331342799
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

Concerning your issues about old coq versions, a common practice is to throw an error at evaluation time. You may add at the beginning of your package something like the following:

```
if !stdenv.lib.versionAtLeast coq.coq-version "8.6"
then throw "HoTT requires Coq 8.6"
else
```
