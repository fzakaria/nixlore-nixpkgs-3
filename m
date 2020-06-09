From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Tue, 09 Jun 2020 16:33:19 +0000
Message-ID: <83171.c641418647@nixpkgs.nixlore.dev>
In-Reply-To: <83171@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#issuecomment-641418647
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m torn, if there’s no real standard we can’t really make it into an
error. A warning sounds okay.

On Tue, Jun 9, 2020 at 4:19 PM Michele Guerini Rocco <
notifications@github.com> wrote:

> *@rnhmjoj* commented on this pull request.
> ------------------------------
>
> In nixos/modules/config/users-groups.nix
> <https://github.com/NixOS/nixpkgs/pull/83171#discussion_r437459432>:
>
> > +        #
> +        # [1]: https://en.wikipedia.org/wiki/Crypt_(C)
> +        let
> +          sep = "\\$";
> +          base64 = "[a-zA-Z0-9./]+";
> +          id = "[a-z0-9-]+";
> +          value = "[a-zA-Z0-9/+.-]+";
> +          options = "${id}(=${value})?(,${id}=${value})*";
> +          scheme  = "${id}(${sep}${options})?";
> +          content = "${base64}${sep}${base64}";
> +          mcf = "^${sep}${scheme}${sep}${content}$";
> +        in
> +          user.hashedPassword != null
> +          -> builtins.match mcf user.hashedPassword != null;
> +        message = ''
> +          The password hash of user "${name}" is not valid. You must set a valid hash or
>
> Currently we don't. Since this format is not specified in any standard I
> think the he only reasonable way is to match the hashes supported by glibc
> (which I believe is the only usable libc in NIxOS) and a few other common
> ones.
>
> To avoid the rejecting valid hashes we could either make this only a
> warning or add a mechanism to let users override the check, maybe something
> with prioities.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/83171#discussion_r437459432>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZX7OKU5MM4DI6BBXIDRVZAFHANCNFSM4LRQRXVA>
> .
>
