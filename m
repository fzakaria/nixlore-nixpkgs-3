From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: disable default go module proxy
Date: Sat, 12 Oct 2019 19:52:29 +0000
Message-ID: <71049.c541356427@nixpkgs.nixlore.dev>
In-Reply-To: <71049@nixpkgs.nixlore.dev>
References: <71049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71049#issuecomment-541356427
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which repo are you seeing this with? I need to go file a bug with the go
team, but I'm only aware of a problem with contest. Another example could
help figure this out :D

On Sat, Oct 12, 2019, 15:09 Wael Nasreddine <notifications@github.com>
wrote:

> *@kalbasit* commented on this pull request.
> ------------------------------
>
> In pkgs/development/go-modules/generic/default.nix
> <https://github.com/NixOS/nixpkgs/pull/71049#discussion_r334249859>:
>
> > @@ -48,6 +48,13 @@ let
>
>      GO111MODULE = "on";
>
> +    # Disable proxying to checksum database. Since Golang 1.13, go uses
> +    # proxy.golang.org as default GOPROXY, and it will cache the latest signed
> +    # tree size and tree hash in $GOPATH/pkg/sumdb/<sumdb-name>/latest, hence
>
> Have you tried simply removing the entire $GOPATH/pkg/sumdb directory
> instead? If we turn off caching, we might end up with a diverging result
> from Go 1.13 used outside of nixpkgs. Context: kubernetes/test-infra#13918
> <https://github.com/kubernetes/test-infra/pull/13918>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/71049?email_source=notifications&email_token=AADWWNYGCCXOYDEW67ZXFKDQOIOHTA5CNFSM4JAD7HA2YY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCHYS5WY#pullrequestreview-301018843>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADWWN4RFHYUGCIUUFD3C3DQOIOHTANCNFSM4JAD7HAQ>
> .
>
