From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipelight lacks mozilla plugin
Date: Thu, 08 Dec 2016 21:04:09 +0000
Message-ID: <21004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21004
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ ls -l $(nix-build -A pipelight)/lib/mozilla/plugins
total 0
```

Even though the expression has this bit:

```nix
postInstall = ''
  $out/bin/pipelight-plugin --create-mozilla-plugins
'':
```

That build step doesn't create any output in the build log. There is no sign of error, but still the plugin isn't built.

Tested both on NixOS 16.09 and latest master.

The reason for wanting pipelight for firefox is to watch HBO Nordic :-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21004
