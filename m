From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate why Python readline doesn't work in some cases.
Date: Sat, 11 Oct 2014 17:41:04 +0000
Message-ID: <3786.c58757843@nixpkgs.nixlore.dev>
In-Reply-To: <3786@nixpkgs.nixlore.dev>
References: <3786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3786#issuecomment-58757843
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is simple: `buildEnv` doesn't setup `$PYTHONPATH`. To use that properly, use `pythonFull`, which is a wrapper.
