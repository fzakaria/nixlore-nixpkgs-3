From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quote paths in makeWrapper
Date: Mon, 20 Mar 2017 12:52:58 +0000
Message-ID: <23511.c287750367@nixpkgs.nixlore.dev>
In-Reply-To: <23511@nixpkgs.nixlore.dev>
References: <23511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23511#issuecomment-287750367
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some broken code in `lib/testing.nix` relying on old `makeWrapper` behaviour. I'm trying to fix that but stumbled into another Bashism:

```
$ foo=(a b c)
$ echo ${foo[@]}
a b c
$ echo "${foo[@]}"
$ # ??????
```

EDIT: no, this works (I can swear `echo` outputted nothing in the script but now it works -- maybe I typoed) -- something else is broken...
