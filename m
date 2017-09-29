From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell with python env, wrong documentation?
Date: Fri, 29 Sep 2017 06:24:11 +0000
Message-ID: <29822.c333041498@nixpkgs.nixlore.dev>
In-Reply-To: <29822@nixpkgs.nixlore.dev>
References: <29822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29822#issuecomment-333041498
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I got it... I copypasted only the `'python35.withPackages(ps: with ps; [ numpy toolz ])'` part when I tried out the command, but otherwise I typed the nix-shell command manually...

and knowing that `-E` is for expression... and that `-p` is not usually used with nix expression arguments...

I tried to run

    nix-shell -E 'python35.withPackages(ps: with ps; [ numpy toolz ])'

instead of

    nix-shell -p 'python35.withPackages(ps: with ps; [ numpy toolz ])'
