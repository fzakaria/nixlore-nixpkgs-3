From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Sun, 29 Mar 2020 22:37:06 +0000
Message-ID: <83630.c605712860@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-605712860
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, didn't know that macos would have problems with that. When I wrote the comment I tried using `install` on NixOS using the `<(…)` and since that worked I figured the `installShellCompletion` would work.

Perhaps `<(…)` would work also on macOS if the `install` command was replaced by
```sh
mkdir -p "$outDir" \
  && cat "$arg" > "$outPath"
  && chmod 644 "$outPath"
```
?

In any case, I'm not against the `-` implementation but figured this solution might be worth considering since it's quite simple. If it can't easily be made to work on macOS then it's a non-starter, though.
