From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: common-updater-scripts: incorrect handling of latest nix's hash mismatch messages
Date: Sun, 03 Feb 2019 19:56:36 +0000
Message-ID: <54962.c460082772@nixpkgs.nixlore.dev>
In-Reply-To: <54962@nixpkgs.nixlore.dev>
References: <54962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54962#issuecomment-460082772
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 31 Jan 2019 09:21:25 -0800, Jan Tojnar <notifications@github.com> wrote:
> ```
> --- a/pkgs/common-updater/scripts/update-source-version
> +++ b/pkgs/common-updater/scripts/update-source-version
> @@ -96,7 +96,7 @@ fi
>  if [ -z "$newHash" ]; then
>      nix-build --no-out-link -A "$attr.src" 2>"$attr.fetchlog" >/dev/null || true
>      # FIXME: use nix-build --hash here once https://github.com/NixOS/nix/issues/1172 is fixed
> -    newHash=$(egrep -v "killing process|dependencies couldn't be built" "$attr.fetchlog" | tail -n2 | sed "s~output path .* has .* hash ‘\(.*\)’ when .* was expected\|fixed-output derivation produced path '.*' with .* hash '\(.*\)' instead of the expected hash '.*'~\1\2~" | head -n1)
> +    newHash=$(egrep -v "killing process|dependencies couldn't be built|wanted: " "$attr.fetchlog" | tail -n2 | sed "s~output path .* has .* hash ‘\(.*\)’ when .* was expected\|fixed-output derivation produced path '.*' with .* hash '\(.*\)' instead of the expected hash '.*'\|  got:    .*:\(.*\)~\1\2\3~" | head -n1)
>  fi
>  
>  if [ -z "$newHash" ]; then
> 
> ```
>
> It is increasingly messy, perhaps we can drop the old regexes, most people probably set `nix.package` instead of changing nix in overlays so this would not be affected.

I'm not sure I follow, but FWIW I ran into this and I set `nix.package`
and don't set it via overlay.  Looks like the new behavior is in 2.2,
the current default for `nix`:
```
$ nix run -f channel:nixos-unstable nix -i -c nix eval '(builtins.fetchurl { url = https://nixos.org; sha256 = "1111111111111111111111111111111111111111111111111111"; })'
error: hash mismatch in file downloaded from 'https://nixos.org':
  wanted: sha256:1111111111111111111111111111111111111111111111111111
  got:    sha256:1q7rksf170b1zhy54b5cwig77ycgdiaibcbh47aq8rrw3szra24w
```
(err formatting might not work for email responses, maybe? sorry :))

I think it's reasonable to drop support for nix older than what's in the tree--
especially since you'd have to overlay to replace it and as you say
would likely do via `nix.package` anyway.

Oh... that's probably what you meant! :D

>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/54962#issuecomment-459429698Non-text part: text/html
