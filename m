From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Introduce environment.profileRelativeSessionVariables
Date: Wed, 11 Sep 2019 17:15:22 +0000
Message-ID: <68492.c530476952@nixpkgs.nixlore.dev>
In-Reply-To: <68492@nixpkgs.nixlore.dev>
References: <68492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68492#issuecomment-530476952
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Originally I didn't have a profileRelativeSessionVariables option and instead simply put profileRelativeEnvVars in the pam configuration with $HOME and $USER replaced by @{HOME} and @{PAM_USER}. Not sure it if it perhaps would be good to return to that idea. I do kind of like separating the PAM and the shell variables, though since it would allow people to use the pam variable syntax.

I actually like it this way, I think I'd expect `profileRelativeEnvVars` to just be in the shell.
A further idea here is to use `sessionVariables` everywhere :smile:
