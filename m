From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Tue, 19 Jan 2016 10:41:01 +0000
Message-ID: <10950.c172813579@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-172813579
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very strange. I'm out for a bit, can you please make two changes in `pkgs/games/steam/chrootenv.nix`in my branch:
- Change `steam` to `bash` in `runScript`;
- Add `glxinfo` to `targetPackages`. 

Then run and call:
- `echo $LD_LIBRARY_PATH`
- `glxinfo`

And show me the results?
