From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.18.1 -> 0.19
Date: Fri, 24 Mar 2017 16:43:35 +0000
Message-ID: <24238.r28953793@nixpkgs.nixlore.dev>
In-Reply-To: <24238@nixpkgs.nixlore.dev>
References: <24238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24238#pullrequestreview-28953793
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails with 
```go
go/src/github.com/spf13/hugo/helpers/general.go:256: cannot use jwalterweatherman.FEEDBACK (type jwalterweatherman.Feedback) as type logPrinter in field value:
        jwalterweatherman.Feedback does not implement logPrinter (Println method has pointer receiver)
github.com/spf13/hugo/utils
# github.com/spf13/hugo/utils
go/src/github.com/spf13/hugo/utils/utils.go:24: undefined: jwalterweatherman.Notepad
go/src/github.com/spf13/hugo/utils/utils.go:39: undefined: jwalterweatherman.Notepad
github.com/spf13/hugo/helpers
# github.com/spf13/hugo/helpers
go/src/github.com/spf13/hugo/helpers/general.go:256: cannot use jwalterweatherman.FEEDBACK (type jwalterweatherman.Feedback) as type logPrinter in field value:
        jwalterweatherman.Feedback does not implement logPrinter (Println method has pointer receiver)
builder for ‘/nix/store/7gc5374gl2iz0djyafjz2c8pyyms3v7f-hugo-0.19.drv’ failed with exit code 12
error: build of ‘/nix/store/7gc5374gl2iz0djyafjz2c8pyyms3v7f-hugo-0.19.drv’ failed
```
on my machine
