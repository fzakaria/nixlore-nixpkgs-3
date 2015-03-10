From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-userenv passes through command line args
Date: Tue, 10 Mar 2015 16:53:30 +0000
Message-ID: <6737.c78096808@nixpkgs.nixlore.dev>
In-Reply-To: <6737@nixpkgs.nixlore.dev>
References: <6737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6737#issuecomment-78096808
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also you don't need a builder.sh there:

```
unpackPhase = "ar x $src; tar xf data.tar.xz";
installPhase = "mkdir $out; mv usr/bin $out/";
```
