From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sun, 04 Aug 2019 10:56:31 +0000
Message-ID: <65802.c517993445@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-517993445
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, committing too much unused memory was the problem.  I still don't understand why I get that 16G limit in cgroup, but in any case I'd think it's better to lower this approach in sage tests.  I successfully tested
```
-            subprocess.call(["java", "-Xmx512m", "-Djava.awt.headless=true",
+            subprocess.call(["java", "-Xmx128m", "-Djava.awt.headless=true",
```
and also 256 (all with the same machine, `--cores 16` with basically nothing else running).  What I don't know is whether this is only used for the tests &ndash; if that's so, I'd feel it's safe to lower the limit (and perhaps even upstream might consider doing it).
