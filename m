From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkcdpass: make available as application
Date: Wed, 29 Apr 2020 00:40:31 +0000
Message-ID: <85487.c620926715@nixpkgs.nixlore.dev>
In-Reply-To: <85487@nixpkgs.nixlore.dev>
References: <85487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85487#issuecomment-620926715
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your original method sounded reasonable, but I think tools would probably
be a better location. I wouldn't worry about moving the other one. It
honestly doesn't matter terribly much.

On Tue, Apr 28, 2020, 6:49 PM Raphael Das Gupta <notifications@github.com>
wrote:

> *@das-g* commented on this pull request.
> ------------------------------
>
> In pkgs/top-level/all-packages.nix
> <https://github.com/NixOS/nixpkgs/pull/85487#discussion_r416969974>:
>
> > @@ -7474,6 +7474,8 @@ in
>
>    xfstests = callPackage ../tools/misc/xfstests { };
>
> +  xkcdpass = with pythonPackages; toPythonApplication xkcdpass;
>
> Hmm ... maybe not.
>
> I placed the new package by looking for the position of pwgen
> <https://github.com/NixOS/nixpkgs/blob/f448ba9f6b404e2314e784a9b2d8a15c30aa3871/pkgs/top-level/all-packages.nix#L6075-L6077>
> (a tool serving a similar purpose) ...
>
> https://github.com/NixOS/nixpkgs/blob/f448ba9f6b404e2314e784a9b2d8a15c30aa3871/pkgs/top-level/all-packages.nix#L6074-L6078
> ... and then scrolling forward to x....
>
> However, if I search for the section titles marked by ###, it seems that
> this is in section "DEVELOPMENT / EMSCRIPTEN"
>
> https://github.com/NixOS/nixpkgs/blob/f448ba9f6b404e2314e784a9b2d8a15c30aa3871/pkgs/top-level/all-packages.nix#L3132-L7826
> which doesn't seem like the right category.
>
> I guess "TOOLS" would be a better fit?
>
> https://github.com/NixOS/nixpkgs/blob/f448ba9f6b404e2314e784a9b2d8a15c30aa3871/pkgs/top-level/all-packages.nix#L506-L3131
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/85487#discussion_r416969974>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ACNZYIZRNKIFSZIHNSAVLTDRO5MPDANCNFSM4MLI3P7Q>
> .
>
