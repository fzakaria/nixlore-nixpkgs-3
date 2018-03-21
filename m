From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-{8.2.2,8.4.2}: fixups mostly for 2-stage cross, musl
Date: Wed, 21 Mar 2018 23:51:27 +0000
Message-ID: <37598.c375133152@nixpkgs.nixlore.dev>
In-Reply-To: <37598@nixpkgs.nixlore.dev>
References: <37598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37598#issuecomment-375133152
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `BuildFlavour` fix is not working because it misses the crucial `import`. That's part of the fixes in #37254.  However, I still believe we might actually rather want to do
```
sed -E "s/^#BuildFlavour[ ]+= ${BuildFlavour}\$/BuildFlavour = ${BuildFlavour}/" < mk/build.mk.sample > mk/build.mk
```
That in turn should also set the `Stage1Only` values right.
