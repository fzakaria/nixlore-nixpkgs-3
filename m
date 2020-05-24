From: "naggie" <naggie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Sun, 24 May 2020 11:10:36 +0000
Message-ID: <87383.c633214821@nixpkgs.nixlore.dev>
In-Reply-To: <87383@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#issuecomment-633214821
X-GitHub-Login: naggie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that needs its own new line, else it's probably parsed as an ldflag:


```
 buildFlagsArray = [ ''-ldflags=-w -s
    -mod=vendor
    -X "github.com/naggie/dstask.VERSION=${version}"
    -X "github.com/naggie/dstask.GIT_COMMIT=${rev}"
  '' ];
```

(a guess -- I've not had time to get nix/nixos running)
