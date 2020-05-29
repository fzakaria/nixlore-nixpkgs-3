From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 3
Date: Fri, 29 May 2020 16:10:10 +0000
Message-ID: <87726.c636056876@nixpkgs.nixlore.dev>
In-Reply-To: <87726@nixpkgs.nixlore.dev>
References: <87726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87726#issuecomment-636056876
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, yes the variable was still to be found inside the class file (might be debugging information). Locally, I made this change which made the tests pass again:
> 
> ```diff
> 
> -          --replace '+ pythonShebang' "+ \"#!${python3}/bin/python\"" \
> 
> +          --replace '#!/usr/bin/env " + pythonExecutableName' "#!${python3}/bin/python\"" \
> 
> ```
> 
> So instead of replacing the `pythonShebang` variable where it is used, I am replacing its value when it is initialized. Which kind of makes introducing the variable in the first place a bit useless... What do you think @kalbasit ?

actually replacing the variable definition is what I had in mind because it’s less error prone than the quoted echo part. BTW did you file a PR upstream?

Excited to jump on Bazel3, thanks for working on this!
