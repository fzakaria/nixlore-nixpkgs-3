From: "vizanto" <vizanto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Update to 1.9.0
Date: Fri, 28 Feb 2014 09:21:29 +0000
Message-ID: <1747.c36333649@nixpkgs.nixlore.dev>
In-Reply-To: <1747@nixpkgs.nixlore.dev>
References: <1747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1747#issuecomment-36333649
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd. Git submodule command was run by Jenkins. Maybe it's a shell argument quoting difference, as they changed some of that in 1.9.0 in the submodule command.

This is the Jenkins log output with 1.9.0:

```
11:35:04 Resetting working tree
11:35:05 FATAL: Command "submodule foreach --recursive git reset --hard" returned status code 1:
```

Note the unquoted git reset --hard

No problems with 1.8.5.2
