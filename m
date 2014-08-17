From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell jailbreak script is inserting invalid type fields
Date: Sun, 17 Aug 2014 06:52:55 +0000
Message-ID: <3638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3638
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you jailbreak `hakyll`, it should fail to build because the jailbreak script is inserting lines that look like this:
```
    if flag(watchserver)
        build-depends: fsnotify >=0.0.6 && <0.1,
                       system-filepath >=0.4.6 && <=0.5
        type: -
        buildable: True
        cpp-options: -DWATCH_SERVER
        other-modules: Hakyll.Preview.Poll
```
I've seen this before, but it's been a while since the last time.

Pinging @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3638
