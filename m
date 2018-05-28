From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Mon, 28 May 2018 05:19:31 +0000
Message-ID: <40990.c392421770@nixpkgs.nixlore.dev>
In-Reply-To: <40990@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#issuecomment-392421770
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative to having `customBash` be a binary would be to use `#!/nix/.../bin/env /nix/.../bin/bash` as the shebang instead, but that would require changing the summary replace of `/bin/bash` with `customBash` to be more specific, and replace differently depending on whether we want the path to bash, or the string to put in the shebang.

Note that the current find and replace also replaces instances of `/bin/bash` in code comments and error messages, so it's already overly generic, but I think fixing it that way would be a bigger change than strictly needed, and would probably uncover other issues.
