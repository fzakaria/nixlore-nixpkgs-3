From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update oraclejdk8 package to use patch 40 (latest)
Date: Fri, 13 Mar 2015 16:54:41 +0000
Message-ID: <6778.c79128731@nixpkgs.nixlore.dev>
In-Reply-To: <6778@nixpkgs.nixlore.dev>
References: <6778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6778#issuecomment-79128731
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I should have explained. Yes that is correct, the current master oraclejdk8 Nix package is not using SHA256 hashes (you can check this by looking at the length of the SHA presently on master). This PR does. I have verified the change works locally on x86_64 linux. HTH. 

Current master SHA for x86_64:

```
$ echo "0nfm4xqd57s8dmkgd0jsrhys8dhfw0fx5d57mq70ramq9dl2jq66" | wc -c
      53
```

This PR's SHA for x86_64:

```
$ echo "c66029684bb8aa0c0eaea7b4d21de00e36a43dcc5a82f6666d489fd27027d559" | wc -c
      65
```

Thanks for checking.
