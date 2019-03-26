From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-5.4.2 eats unterminated line in command output
Date: Tue, 26 Mar 2019 13:58:30 +0000
Message-ID: <30121.c476653673@nixpkgs.nixlore.dev>
In-Reply-To: <30121@nixpkgs.nixlore.dev>
References: <30121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30121#issuecomment-476653673
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this issue, too. It took a lot of my time understanding that zsh's configuration was the problem, not my program.

```
autoload -U promptinit && promptinit && prompt walters
```
the last 'promp walters' is causing it.

It could be fixed by setopt prompt_sp
If you added this to promptInit after walter I think people (me ?) would be happy :)
