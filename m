From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ruby path in gitAndTools.hub
Date: Tue, 21 Oct 2014 19:57:06 +0000
Message-ID: <4575.c59988328@nixpkgs.nixlore.dev>
In-Reply-To: <4575@nixpkgs.nixlore.dev>
References: <4575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4575#issuecomment-59988328
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madjar Nope, unfortunately not. :(

With current git master of nixpkgs, I get:

```
$ hub
/home/fpletz/.nix-profile/bin/hub: /nix/store/j8fazj40azabllknnppbwv7yhpsfwpf6-hub-1.12.2/bin/.hub-wrapped: /usr/bin/ruby: bad interpreter: No such file or directory
/home/fpletz/.nix-profile/bin/hub: line 3: /nix/store/j8fazj40azabllknnppbwv7yhpsfwpf6-hub-1.12.2/bin/.hub-wrapped: Success
```

The shebang of `/home/fpletz/.nix-profile/bin/hub: /nix/store/j8fazj40azabllknnppbwv7yhpsfwpf6-hub-1.12.2/bin/.hub-wrapped` is `#!/usr/bin/ruby --disable-gems`.
