From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_travis-ci:_don=E2=80=99t_merge_prs?=
Date: Sun, 17 Sep 2017 21:19:48 +0000
Message-ID: <29506.c330090208@nixpkgs.nixlore.dev>
In-Reply-To: <29506@nixpkgs.nixlore.dev>
References: <29506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29506#issuecomment-330090208
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might make sense to add a delay to the start of the travis-ci PR run because it seems many people including me commit something and a few minutes later realize that there still needs to be done something and force push again. Even this PR created three build runs. (https://travis-ci.org/NixOS/nixpkgs/builds/276596580, https://travis-ci.org/NixOS/nixpkgs/builds/276601311 and https://travis-ci.org/NixOS/nixpkgs/builds/276602831)
It seems that the CI system gets stressed out too much because of this for no good reason.
If one would add a delay of say 30 to 60 minutes, many of the builds would vanish and the overall time should go down drastically.
Even better would be if an old build run could be canceled before a new one is created.
