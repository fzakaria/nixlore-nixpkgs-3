From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: build each package single-threaded
Date: Sun, 06 Jan 2019 04:15:23 +0000
Message-ID: <53390.c451713983@nixpkgs.nixlore.dev>
In-Reply-To: <53390@nixpkgs.nixlore.dev>
References: <53390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53390#issuecomment-451713983
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 - It looks like the build failed due to running out of space on the builder (EDIT: on `x86_64-linux`, looks like the `aarch64-linux` build succeeded, and the Darwin build timed out):
```
cannot link '/nix/store/.links/1zb3j2wvqcwgq3k6bhx63isr9qd4fm9ayf5c18qyxxcds643l468' to '/nix/store/292y1nd3595hcc444v4hn12z0k2mpqhl-go-1.11.4/share/go/src/cmd/compile/internal/types/type.go': No space left on device
cannot link '/nix/store/.links/15npiazz09z6wmsr57g7cmrf2vihjfa9dsry1ga413gvl1nriwh8' to '/nix/store/292y1nd3595hcc444v4hn12z0k2mpqhl-go-1.11.4/share/go/src/net/lookup_unix.go': No space left on device
cannot link '/nix/store/.links/1bq9gv5i4276pxsyn3nwqqzys47dmcp6vgp3is8pdny0anwdlzn8' to '/nix/store/292y1nd3595hcc444v4hn12z0k2mpqhl-go-1.11.4/share/go/pkg/linux_amd64_race/hash.a': No space left on device
cannot link '/nix/store/.links/1yxziwxr9w38y39l2xna0h73hj2wm5janva5n2752hf3l2p3lgav' to '/nix/store/292y1nd3595hcc444v4hn12z0k2mpqhl-go-1.11.4/share/go/pkg/linux_amd64/regexp.a': No space left on device
```

Any suggestions?
