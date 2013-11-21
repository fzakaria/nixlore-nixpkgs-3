From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate replacing makeWrapper shell script with an executable
Date: Thu, 21 Nov 2013 15:58:12 +0000
Message-ID: <1263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1263
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just capturing a discussion from #nixos IRC:
```
<shlevy> replace makeWrapper with a c program  [15:52]
<phreedom_> shlevy: now that may be more interesting  [15:53]
<shlevy> phreedom_: It would be really easy
<shlevy> But I suspect people will complain about the opacity of it all
<shlevy> Want to be able to cat the wrapper and see what it's doing to the env
<phreedom_> shlevy: you can always just replace the #!/bin/bash with
            #!/faster/wrapper  [15:54]
<phreedom_> i don't know how much you are going to save over sh
<phreedom_> it needs benchmarking
<shlevy> True
```
Before starting anywork, we should:
```
<phreedom_> ocharles: for example try benchmarking wrapped and non-wrapped app
            first
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1263
