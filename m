From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Comply with the Personal Use and Evaluation License
Date: Tue, 16 Jul 2013 19:40:32 +0000
Message-ID: <675.c21067828@nixpkgs.nixlore.dev>
In-Reply-To: <675@nixpkgs.nixlore.dev>
References: <675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/675#issuecomment-21067828
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbenoist: Merged manually. I had to move extpackRevision out of the requireFile call, because of this:

```
$ nix-build -A linuxPackages.virtualbox
error: `requireFile' at `/home/bfo/nixpkgs/pkgs/build-support/trivial-builders.nix:85:17' called with unexpected argument `extpackRevision'
```

It's a bit funny, now that Oracle has put out new releases, the version we require isn't listed anymore directly in the "Downloads" page. You have to scroll down and click on "VirtualBox older builds", then click on the "4.2" link and _then_ click on the final link :-)

Go here to find it: https://www.virtualbox.org/wiki/Download_Old_Builds_4_2
