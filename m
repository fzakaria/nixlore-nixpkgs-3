From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: init at 2.3.3
Date: Thu, 10 Oct 2019 15:15:38 +0000
Message-ID: <70403.r300148825@nixpkgs.nixlore.dev>
In-Reply-To: <70403@nixpkgs.nixlore.dev>
References: <70403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70403#pullrequestreview-300148825
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.
Not necessary but something about the cosmetics again:
I prefer to have my deps sorted by nativeBuildInputs (`stdenv`, `cmake`, ...), then buildInputs (`libxyz`, ...) and then check and postBuild deps. All of these groups sorted by alphanumerical order (but stripping away very generic prefixes like `lib`. That is just a personal preference, but I think it looks nice plus deps are named in the same order in the arguments and the vars, so that checking for deps which are mentioned in the arguments but not mentioned anywhere in the build are easier to spot by eye.

Reviewed-by: wucke13 <wucke13@users.noreply.github.com>
