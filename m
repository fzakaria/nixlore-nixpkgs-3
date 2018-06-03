From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Sun, 03 Jun 2018 21:08:27 +0000
Message-ID: <41375.rc192602437@nixpkgs.nixlore.dev>
In-Reply-To: <41375.rc192566888@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.rc192566888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r192602437
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libutempter/default.nix b/pkgs/development/libraries/libutempter/default.nix
> @@ -26,6 +27,17 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      description = "Interface for terminal emulators such as screen and xterm to record user sessions to utmp and wtmp files";
> +    longDescription = ''
> +    Requires a wrapper to work.

I guess I'll undo the patch to `libutempter`, modify the code of `mosh` to call `utempter_set_helper`to use `utempter` from the PATH, and wrap the generated `mosh` binary, adding all three `/run/wrappers/bin/utempter`, `/var/lib/utempter/utempter`and `${out}/lib/utempter/utempter` (in that priority) to PATH.
I guess that should cover as many bases as possible.

But I'll be gone for the week, so I'll have to continue this the week after. So expect this to take a while.
