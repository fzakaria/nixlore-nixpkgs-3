From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-daemon's Preferences window does not appear
Date: Thu, 09 Nov 2017 21:02:52 +0000
Message-ID: <31454.c343290454@nixpkgs.nixlore.dev>
In-Reply-To: <31454@nixpkgs.nixlore.dev>
References: <31454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31454#issuecomment-343290454
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the problem, directly caused by 3378dbbeed1e69050308a4c45dd9eecc5b92567d:

```
[pid 28665] execve("/nix/store/w3ak8w2w0fv1hmcjx1l8g6r1rg4lvpbh-ibus-1.5.16/bin/ibus-setup", ["/nix/store/w3ak8w2w0fv1hmcjx1l8g"..., "ibus-setup"], 0x7ffdcf8b7e08 /* 97 vars */) = -1 ENOENT (No such file or directory)
[pid 28665] +++ exited with 1 +++
```

`ibus-daemon` needs to invoke `ibus-setup` when the user wants to configure `ibus`, so I don't see the point in removing it from the `ibus` closure: if `ibus` can't find `ibus-setup` one way or another, `ibus` doesn't function correctly.

/cc @edolstra
