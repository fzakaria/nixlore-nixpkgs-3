From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Update a bunch (148+) of homepages (permanent redirect problems as found by repology)
Date: Mon, 01 Jan 2018 04:11:54 +0000
Message-ID: <33263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33263
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is my effort for #30636, well, a first blast at trying to fix the easy issues.

The repository was passed through a script, specific version used available here:

 * https://github.com/samueldr/repology-autofixer/commit/1730c627bc0a28990072aadc9836cf882ad1ad3c

It has changed *mostly* meta homepage URLs, **BUT**, some download URLs have been changed. This is a side-effect of the dumb (but effective) way the change is handled. All download URLs that were a sub-path of the homepages have been automatically converted. For all URLs changed, this happened to be http→https.

###### Things done

*Nothing was tested*, no build of any of the affected software was done as this is all metadata changes.

The commits have been viewed (with my eyeballs) one by one. I have checked a couple of them manually to see whether all was right or not, especially when download URLs were changed too. If something fails, it's likely that it is the download URL, and that download URL already was previously failing.

YES, if anything fails, (except for URLs having disappeared), I'll take responsibility and *clean it through the script*.

* * *

Last, I would like to know if there's already some guidelines for commits made with automated tools. This is the way my commits look (the quote quotes the problem as stated in repology):

```
zeal: Updates homepage URL.

This commit automatically fixes the following problem:

> Homepage link "http://zealdocs.org/" is a permanent redirect to
> "https://zealdocs.org/" and should be updated

(Commit automatically made using repology-autofixer)
```

If there is anything you would like added or changed to the messages, just ask, running this script is *really cheap*, it's basically one API request, and some (short) waiting time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33263
base-commit: 5c66d653a267ecbddcc0e7d0025564006105dc51
