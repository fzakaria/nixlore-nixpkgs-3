From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 3
Date: Mon, 25 May 2020 14:11:43 +0000
Message-ID: <87726.c633591400@nixpkgs.nixlore.dev>
In-Reply-To: <87726@nixpkgs.nixlore.dev>
References: <87726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87726#issuecomment-633591400
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> patch-shebangs is a script we run (automatically) as part of our builds to exactly do this, convert such shebangs to absolute paths in the nix store.

Ah, OK. But, this fails here since  the files are compiled to class files (and I suppose the script runs afterwards) and also the code to replace looks like this:
```java
                   "echo '#!/usr/bin/env "
                        + pythonExecutableName
                        + ...
```
So it spans multiple lines with all sorts of quoting and string concatenation going on...
