From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Mon, 24 Oct 2016 03:30:25 +0000
Message-ID: <16286.rc84617081@nixpkgs.nixlore.dev>
In-Reply-To: <16286.rc82954113@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev> <16286.rc82954113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#discussion_r84617081
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/20.nix b/pkgs/tools/security/gnupg/20.nix
> @@ -3,13 +3,13 @@
>  
>  # Each of the dependencies below are optional.
>  # Gnupg can be built without them at the cost of reduced functionality.
> -, pinentry ? null, x11Support ? true
> +, pinentry ? null, guiSupport ? true

I'm one of those people and the option is broken for me now. I had pinentry installed in homebrew and gnupg would pick that up and ask me for my password in x11 session. Worst part is that if I uninstall pinentry, the gnupg will just stop working (I use it with `git commit`):

```
gpg: signing failed: No pinentry
gpg: signing failed: No pinentry
error: gpg failed to sign the data
fatal: failed to write commit object
```

I haven't tried it on linux, but it might be that this option is not working there too.

edit: `x11Support` was introduced in https://github.com/NixOS/nixpkgs/commit/6b9bb7231958340d21ed15c3b5e730710a3b9d14
