From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Be more obvious about using bash features
Date: Thu, 10 Jul 2014 12:17:00 +0000
Message-ID: <3207.c48596810@nixpkgs.nixlore.dev>
In-Reply-To: <3207@nixpkgs.nixlore.dev>
References: <3207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3207#issuecomment-48596810
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, Yes. loadenv.sh requires bash, and `@shell@` isn't guaranteed to be bash. `@shell@` comes from the "shell" derivation input (myEnvFun { shell = ...; }), and defaults to bash, but the user is free to set "shell = zsh", which breaks myEnvFun. Not good.

So yes, I think we should have an explicit bash shebang.
