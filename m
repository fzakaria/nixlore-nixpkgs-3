From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xcrun from xcbuild doesn't -find things
Date: Tue, 10 Oct 2017 05:24:00 +0000
Message-ID: <30269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30269
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer put together a nice Nix xcodebuild SDK but it seems like `xcrun` hasn't learned about it:

From a fairly recent commit:

```
$ nix-shell -p xcbuild
[nix-shell:~]$ xcrun -find cc
error: unable to find sdk: ''
```

Similar with the various other subcommands like `--show-sdk-path`. @matthewbauer any idea what might be wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30269
