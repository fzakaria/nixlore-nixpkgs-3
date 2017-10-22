From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get GitHub to pick up and display our license properly
Date: Sun, 22 Oct 2017 16:19:31 +0000
Message-ID: <25705.c338489662@nixpkgs.nixlore.dev>
In-Reply-To: <25705@nixpkgs.nixlore.dev>
References: <25705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25705#issuecomment-338489662
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that GH uses the `licensee` Ruby gem from https://ben.balter.com/licensee/

This tool picks up the COPYING file but it is not able to identify the license with enough confidence.
Here is a local test :
```bash
$ ./result/bin/licensee ~/.nox/nixpkgs/
License: Other
Matched files: ["COPYING"]
COPYING:
  Content hash: 1a275a760c40a06ff4beee9826964d5273e26f77
  Attribution: Copyright (c) 2003-2017 Eelco Dolstra and the Nixpkgs/NixOS contributors
  License: Other
  Closest licenses:
    * BSD-3-Clause-Clear similarity: 46.15%
```

Now if we remove the foot note entirely :
```shell
License: MIT License
Matched files: ["COPYING"]
COPYING:
  Content hash: d64f3bb4282a97b37454b5bb96a8a264a3363dc3
  Attribution: Copyright (c) 2003-2017 Eelco Dolstra and the Nixpkgs/NixOS contributors
  Confidence: 100.00%
  Matcher: Licensee::Matchers::Exact
  License: MIT License
```


So +1 on moving this footnote into another file. README is already quite crowded...
What about creating a new NOTICE file that would says something like "_see COPYING_" plus the important note ?
