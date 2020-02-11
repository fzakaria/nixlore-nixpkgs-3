From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli: disable telemetry
Date: Tue, 11 Feb 2020 19:21:37 +0000
Message-ID: <79478.c584806211@nixpkgs.nixlore.dev>
In-Reply-To: <79478@nixpkgs.nixlore.dev>
References: <79478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79478#issuecomment-584806211
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhl I can see your point, although I fail to understand why someone wanted to use telemetry (`aws-sam-cli` even disable it in their tests).

Note that for example `powershell` disables telemetry in the wrapper 
https://github.com/NixOS/nixpkgs/blob/a0ef7ad1d60ee28dced446b5c6dfa1895036468f/pkgs/shells/powershell/default.nix#L34

(Disclosure: I somewhat contributed to those setting with #74516)

If you still prefer to have the option to enable telemetry, I would propose instead that we generate the wrapper with telemetry disabled by default and add a conditional parameter to the derivation to **explicitly** enable telemetry.

Would you be OK with that?

Thanks
