From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mismatch between /etc/systemd/user and /run/current-system/sw/lib/systemd/user
Date: Sun, 04 Nov 2018 16:41:36 +0000
Message-ID: <19110.c435684999@nixpkgs.nixlore.dev>
In-Reply-To: <19110@nixpkgs.nixlore.dev>
References: <19110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19110#issuecomment-435684999
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My reading of this issue:
- systemd typically provides a "global" installation location and also a location based on `XDG_DATA_DIRS`.
- We typically don't use the global location and instead rely on the fact that `/run/current-system/sw/share` is on `XDG_DATA_DIRS`.
    - This lets us get uniform behaviour between packages installed in system profiles and user profiles, which is nice.
- However, the global install location and the `XDG_DATA_DIRS` locations differ for user units: the global one is in `lib`, the `XDG_DATA_DIRS` one has no prefix (with the data directory itself usually being called `share`).
- We just link files into profiles as the prefixes that packages put them in. Most packages put them in the global prefix (`lib`). Consequently we install the files to `/run/current-system/sw/lib`, but that's not somewhere systemd looks.
    - I imagine such packages also work badly if you try and install them into your home directory or something but hey :man_shrugging: 

Potential fixes:
- Try to persuade systemd to be more consistent about the lookup location.
    - Or we can just patch ours.
    - That said, this doesn't actually help us because packages will still put things in `lib` instead of `share`.
- Add the `lib` subdir of profiles to `XDG_DATA_DIRS`
    - Who knows what else this might break, though.
- Manually patch lots of packages to put their systemd units in `share` rather than `lib`.
- The same patching, but automagically somehow.

I think my preference would be the second option, but I don't know whether it has other drawbacks.
