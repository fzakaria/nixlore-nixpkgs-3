From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.tsun doesn't start up
Date: Mon, 18 May 2020 22:58:54 +0000
Message-ID: <88046.c630478100@nixpkgs.nixlore.dev>
In-Reply-To: <88046@nixpkgs.nixlore.dev>
References: <88046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88046#issuecomment-630478100
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried `nix-shell -p nodePackages.typescript nodePackages.tsun`, but
this yields the same error message as above, which I produced with my main
`configuration.nix`, where I have
``` nix
{
  systemPackages = with pkgs;
    [nodePackages.typescript nodePackages.tsun]
}
```
Is there a more idiomatic way of installing `tsun`, either locally or
globally?

On Mon, May 18, 2020 at 8:00 AM Terje Larsen <notifications@github.com>
wrote:

> I am not sure how to fix this as it is not a dependency of the tsun
> package, it is defined as a peer dependency and this expression is
> generated from a simple JSON file. Of course it should be fixable with
> overriding and specifying typescript as a dependency, but I don't see any
> other packages that have these kind of overrides, thus I am not sure how to
> do it for node packages. I know some other generated packages have some
> overrides that adds missing dependencies/applies patches and things like
> that.
>
> For now you should be able to include both packages (typescript and tsun)
> to get it to work.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/88046#issuecomment-630241124>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AG65GOSS6YYVW3UIWHNM443RSFESVANCNFSM4NDWPZUA>
> .
>
