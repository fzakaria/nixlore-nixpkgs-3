From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.3.1 -> 1.3.2
Date: Tue, 05 May 2020 10:44:35 +0000
Message-ID: <86857.c623982155@nixpkgs.nixlore.dev>
In-Reply-To: <86857@nixpkgs.nixlore.dev>
References: <86857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86857#issuecomment-623982155
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg:
> What happens when you build from the checkout as opposed to the release tarball?

### Git checkout

I was discussing this issue with them upstream a couple of years ago. They have invented their-own versioning inside a project:
```
nix-shell . -A handbrake
unpackPhase
cd source
patchPhase
scripts/repo-info.sh    # source: https://github.com/HandBrake/HandBrake/blob/8e2a08267705f09e92f06289820ad6ebbfc9040e/scripts/repo-info.sh
```

Output:

> URL=
> HASH=ccb2e7234e01a2a07f537512045f7511583deaf9
> SHORTHASH=ccb2e7234e0
> REV=224188
> BRANCH=handbrake-1.3.2
> REMOTE=
> DATE=2020-05-05 12:44:02 +0300

And this returned information results into `probe: repo info...(fail) code 1`

Results in build log:
```
source root is source
patching sources
configuring
...
probe: repo info...(fail) code 1
probe: version.txt...(fail)
ERROR: HandBrake is missing version information it needs to build properly.
Clone the official git repository at https://github.com/HandBrake/HandBrake.git
or download an official source archive from https://handbrake.fr
; configure stop.
compute: project data...
builder for '/nix/store/vwispj413x66pgh419awlgd6z9vj3nnv-handbrake-1.3.2.drv' failed with exit code 1
```

I got no description on what this situation is about, threads I've participated in or read resolve things replying "use website tarball".

### Tarball package

Running same script in itL
```
scripts/repo-info.sh
```

Also results into `probe: repo info...(fail) code 1`, but now of the other kind

> fatal: not a git repository (or any of the parent directories): .git
> fatal: not a git repository (or any of the parent directories): .git
> Not a valid repository.

And that situation "works" in the tarball:

```
probe: repo info...(fail) code 1
probe: version.txt...(pass)
...
```

If to give the long answer.

As I understand that there does not exist the case to succesfully go there proselytize and rip-out their internal distribution & versioning - I do not worry about this too much.
