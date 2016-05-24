From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: ensure TERMINFO is set before user shells are run
Date: Tue, 24 May 2016 13:34:36 +0000
Message-ID: <15384.c221270325@nixpkgs.nixlore.dev>
In-Reply-To: <15384@nixpkgs.nixlore.dev>
References: <15384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15384#issuecomment-221270325
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm @layus 
Ah, I mis-read `terminfo(5)` then. 

`environment.profileRelativeEnvVars` is set **by** the shell, not before the shell, so that does not solve the problem. Setting `TERMINFO_DIRS` in `environment.sessionVariables` and just appending to it elsewhere would probably work, but it's too late at night for me to think particularly well, so I'll take another look at this tomorrow.
