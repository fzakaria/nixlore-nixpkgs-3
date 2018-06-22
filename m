From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] git: 2.17.1 -> 2.18.0
Date: Fri, 22 Jun 2018 15:38:33 +0000
Message-ID: <42376.c399484398@nixpkgs.nixlore.dev>
In-Reply-To: <42376@nixpkgs.nixlore.dev>
References: <42376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42376#issuecomment-399484398
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests newly failing (perhaps didn't exist previously, haven't checked):

#### t9902-completion
 "sourcing the completion script clears cached --options" -- I'm seeing this in the logs which seems likely to be related but I'm not sure:
```
/build/git-2.18.0/t/../contrib/completion/git-completion.bash: line 354: compgen: command not found
```
This is printed even when the failing sub-test is disabled, but may be worth checking anyway.

#### editor with a space

Not sure why these fail, perhaps tests end up using the sandbox shell instead of bash? Might be good to double-check the installed result manually re:ensuring this behavior isn't broken.

#### split-index

Still fails, still unsure what's going on here :(.
