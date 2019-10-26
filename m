From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Sat, 26 Oct 2019 08:14:28 +0000
Message-ID: <69130.c546581469@nixpkgs.nixlore.dev>
In-Reply-To: <69130@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#issuecomment-546581469
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I appreciate that this is trying to be helpful, but I'm wary of making vimacs work differently in Nix than elsewhere, and just the _difference_ creating another little pain point when someone is trying to migrate a bunch of their things to Nix at the same time.

That's sensible, I appreciate your point of view.  We can match upstream in both cases and leave it to the user to override.

> ```
>   extraArgs = ''-c "set nopaste" -c "inoremap <C-c> <C-l>"'';
>   buildCommand = ''
>     ...
>     '--cmd "let g:VM_Enabled = 1" --cmd "set rtp^=@rtp@" ${extraArgs}' \
>     ...
> ```
>
> and then if someone doesn't want this, they can
>
> ```
> self: super: {
>   vimacs = super.vimacs.overrideAttrs(_: { extraArgs = ""; });
> }
> ```
I was planning to do the opposite (leave `extraArgs` empty and support override to add them).

I'm pretty new to Nix, but tried testing this as suggested above with a `.config/nixpkgs/overlays` and found that I could override `extraArgs`, but it would not apply to the `buildCommand` expansion.

Would `extraArgs` need to move to arguments to avoid having the end user also override the `buildCommand`?  Or am I not applying it at the right point/way?
