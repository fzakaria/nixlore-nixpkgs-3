From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: 9.5.20 -> 9.5.21, 9.6.16 -> 9.6.17, 10.11 -> 10.12, 11.6 -> 11.7, 12.1 -> 12.2
Date: Mon, 17 Feb 2020 11:17:50 +0000
Message-ID: <80328.c586945519@nixpkgs.nixlore.dev>
In-Reply-To: <80328@nixpkgs.nixlore.dev>
References: <80328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80328#issuecomment-586945519
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should not treat those as mass rebuilds, so no need to base on `staging`.

I recall someone told me it is fine to merge pg to master. But let's check that.

I took as an example one of previous CVE pg updates: https://github.com/NixOS/nixpkgs/pull/63601
I did backport to 19.03 on 2019-06-23.

Looking at Hydra, I found the evaluation which picked up my commit: https://hydra.nixos.org/eval/1526884?filter=&compare=1526814&full=#tabs-still-succeed
It lasted ~40 minutes and completed at 2019-06-23 21:55:30

Hydra eval had revision 8634c3b619909db7fc747faf8c03592986626e21. We can then lookup when was 19.03 channel switched to that revision using an awesome @grahamc service https://channels.nix.gsc.io/nixos-19.03/history-v2

Indeed, there is a line
```
8634c3b619909db7fc747faf8c03592986626e21 1561092479 1561361411
```
Format is ["commit-hash date-of-commit date-of-advancement"](https://channels.nix.gsc.io/nixos-19.03/README.txt). We don't care about date-of-commit, because it is not date of git push, but date-of-advancement is one when all builds were finished and channel advanced.

```
$ date -d @1561361411 --iso-8601=seconds
2019-06-24T10:30:11+03:00
```
So, comparing it to my backport push date, I conclude it took ~12 hours to rebuild all the Qt stuff which depends on postgresql (modulo non-adjusted timezone errors).

Is 12 hours a mass-rebuild? I have vague memories that threshold is 3 days, but cc @vcunat as knowledge bearer and potentially interested (https://github.com/NixOS/nixpkgs/issues/19045)
