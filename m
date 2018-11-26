From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.manuel: 1.8.0 -> 1.10.1
Date: Mon, 26 Nov 2018 10:28:21 +0000
Message-ID: <51029.c441590745@nixpkgs.nixlore.dev>
In-Reply-To: <51029@nixpkgs.nixlore.dev>
References: <51029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51029#issuecomment-441590745
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the changes to the package break the following pacakges according to `nix-review` (you can test dependant packages using `nix-review rev $your_revision_to_test`):

```
11 package(s) failed to build:
i3pystatus python27Packages.praw python27Packages.prawcore python27Packages.scrapy python27Packages.testfixtures python27Packages.tokenserver python37Packages.praw python37Packages.prawcore python37Packages.scrapy python37Packages.sopel python37Packages.testfixtures
```

It would be great if you could check if those packages were broken because of the dependency bump :)
