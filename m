From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git drops nix store paths into git hook shebangs, breaking them on GC
Date: Fri, 17 Jul 2020 18:32:07 +0000
Message-ID: <54550.c660273109@nixpkgs.nixlore.dev>
In-Reply-To: <54550@nixpkgs.nixlore.dev>
References: <54550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54550#issuecomment-660273109
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into the same issue. Solved it in my repo by replacing the shebang with `#!/usr/bin/env bash` by hand, but I guess the best solution would be to get upstream to use that kind of shebang.
