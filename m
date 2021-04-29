From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable part of version instead of pname
Date: Thu, 29 Apr 2021 08:13:35 +0000
Message-ID: <68518.c829032320@nixpkgs.nixlore.dev>
In-Reply-To: <68518@nixpkgs.nixlore.dev>
References: <68518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68518#issuecomment-829032320
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disadvantage would be that nix-env would not update from unstable version to stable after stabilization because year would be almost certainly greater than whatever stable major version. But that is an issue with the current rule as well – even worse, actually, since `nix-env` will consider them two different packages and will not update even with `--always` (which should [IMO](https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-711035515) be the default).

(That's why I sometimes give up and insert a zero component before the year so that the ordering is right)

>The first step would probably be formulating why are the current rules not good enough. Then we can compile list of alternatives and compare them against the criteria. It would be especially useful to look at what other distros do. IIRC, Arch did something like `$lastStableVersion-git+$commitHash` which would solve the `parseDrvName` issue and upgrades between stable and temporarily unstable versions – but not upgrades between unstable versions without `--always` since commit hashes are not monotonous.

$lastStableVersion-unstable-$date-$hash would be so nice to have agreed…
