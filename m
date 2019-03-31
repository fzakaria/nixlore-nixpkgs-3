From: "stellarhoof" <stellarhoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using connman with iwd is impossible due to incorrect assertion
Date: Sun, 31 Mar 2019 16:47:30 +0000
Message-ID: <56125.c478358017@nixpkgs.nixlore.dev>
In-Reply-To: <56125@nixpkgs.nixlore.dev>
References: <56125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56125#issuecomment-478358017
X-GitHub-Login: stellarhoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI guys, ConnMan doesn't really keep up to date with iwd and integration between the two might lead to frustration. See
- [No iwd scan integration](https://lists.01.org/pipermail/iwd/2018-August/004717.html) and https://wiki.archlinux.org/index.php/ConnMan#Error_/net/connman/technology/wifi:_Not_supported
- [iwd issues in connman bug tracker](https://01.org/jira/browse/CM-693?jql=project%20%3D%20CM%20AND%20text%20~%20%22iwd%22%20ORDER%20BY%20created%20DESC)

The best bet for now is to use network manager with iwd (https://github.com/NixOS/nixpkgs/pull/51803)
