From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] caddy: 0.8.3 -> 0.9
Date: Fri, 12 Aug 2016 11:46:36 +0000
Message-ID: <17680.c239426244@nixpkgs.nixlore.dev>
In-Reply-To: <17680@nixpkgs.nixlore.dev>
References: <17680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17680#issuecomment-239426244
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it work after that?
You're right about an example in the readme. I tried to imitate `godep` in `go2nix` where you do `godep save` inside you project -> https://github.com/tools/godep#how-to-use-godep-with-a-new-project
In your case, you should to:

```
go get github.com/lucas-clemente/quic-go
cd $GOPATH/src/github.com/mholt/caddy
go2nix save
```

This should produce deps.json for you.
