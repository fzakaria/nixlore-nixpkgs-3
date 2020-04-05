From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windowchef: init at 0.5.0
Date: Sun, 05 Apr 2020 03:07:46 +0000
Message-ID: <84305.rc403641956@nixpkgs.nixlore.dev>
In-Reply-To: <84305@nixpkgs.nixlore.dev>
References: <84305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84305#discussion_r403641956
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/windowchef/default.nix b/pkgs/applications/window-managers/windowchef/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ libxcb libXrandr xcbutil xcbutilkeysyms xcbutilwm xcbproto];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A stacking window manager that cooks windows with orders from the Waitron";
> +    homepage = "https://github.com/tudurom/windowchef";
> +    maintainers = with maintainers; [ bhougland18 ];

I think the best course of action is to change this to what is present in the current maintainers list (`bhougland`) and submit a followup PR later, renaming all instances of `bhougland` to `bhougland18`.

Or, you could just let your maintainer handle be `bhougland` and allow it to be slightly different from your GitHub handle.

Either way works.
