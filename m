From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udpt: init at 2016-02-20
Date: Sun, 02 Oct 2016 20:30:29 +0000
Message-ID: <19171.c250993763@nixpkgs.nixlore.dev>
In-Reply-To: <19171@nixpkgs.nixlore.dev>
References: <19171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19171#issuecomment-250993763
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Correct, it seems the issue is new to the latest version of boost packaged in master. I look into it.

EDIT: It looks like this is related to `::` explicit global namespacing - https://bbs.archlinux.org/viewtopic.php?id=53751

The issue does not appear when building with nixpkgs stable (16.03)

EDIT2: more like it is related to Optimization in place where global functions maybe come macros ... https://stackoverflow.com/questions/14431776/c-ntohs-fails-on-higher-optimization-levels
