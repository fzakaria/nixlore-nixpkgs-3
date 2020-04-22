From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "st: copy config file in 'prePatch' instead of 'preBuild'"
Date: Wed, 22 Apr 2020 19:22:09 +0000
Message-ID: <85775.c617980622@nixpkgs.nixlore.dev>
In-Reply-To: <85775@nixpkgs.nixlore.dev>
References: <85775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85775#issuecomment-617980622
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: I have updated the commit to add the custom configuration in the `postPatch` phase. So the patches (`inherit patches`) are applied first and the configuration is dropped (`postPatch`) afterwards.
What is your opinion on this?
