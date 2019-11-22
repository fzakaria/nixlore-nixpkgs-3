From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-machete: init at 2.12.1
Date: Fri, 22 Nov 2019 13:44:47 +0000
Message-ID: <73907.r321552475@nixpkgs.nixlore.dev>
In-Reply-To: <73907@nixpkgs.nixlore.dev>
References: <73907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73907#pullrequestreview-321552475
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You can use `installShellCompletion`:

```diff
-      install -D completion/git-machete.completion.bash $out/etc/bash_completion.d/git-machete
-      install -D completion/git-machete.completion.zsh $out/share/zsh/site-functions/_git-machete
+      installShellCompletion
+        --name git-machete completion/git-machete.completion.bash
+        --name _git-machete completion/git-machete.completion.zsh
```
