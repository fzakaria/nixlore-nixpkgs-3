From: "Targuinia" <Targuinia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot set Elvish shell as login shell
Date: Fri, 29 Jun 2018 20:11:51 +0000
Message-ID: <42764.c401461591@nixpkgs.nixlore.dev>
In-Reply-To: <42764@nixpkgs.nixlore.dev>
References: <42764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42764#issuecomment-401461591
X-GitHub-Login: Targuinia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, maybe scratch this.

I just tried using Elvish as a login shell, but this causes all sorts of problems, as it cannot source /etc/profile, which causes you to have an empty environment, and it would probably be best if you would be unable to actually set it as a login shell.

For now I am falling back on setting bash as login shell, and then using `exec elvish`
