From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Wed, 26 Feb 2020 22:36:03 +0000
Message-ID: <80169.c591680093@nixpkgs.nixlore.dev>
In-Reply-To: <80169@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#issuecomment-591680093
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a more proper fix (that cleanly shuts down the container with just
systemctl stop). We have a slight difference between the way upstream calls
systemd-nspawn. I have a patch ready and I'll test if it works tomorrow.
Wil also get rid of the WINCH hacks so that's good too.

This serves as a reminder to send that tomorrow when I have internet again
:)

On Wed, Feb 26, 2020, 23:06 Danylo Hlynskyi <notifications@github.com>
wrote:

> *@danbst* commented on this pull request.
> ------------------------------
>
> In pkgs/tools/virtualization/nixos-container/nixos-container.pl
> <https://github.com/NixOS/nixpkgs/pull/80169#discussion_r384782585>:
>
> >         nixos-container status <container-name>
>         nixos-container update <container-name>
> +       nixos-container restart <container-name>
> +       nixos-container stop <container-name>  -- shutdown container cleanly, wait until stopped
> +       nixos-container terminate <container-name> -- halt container, like hard poweroff
> +       nixos-container destroy <container-name> -- terminate (halt) container and remove state data
>
> well, technically yes, but it's fine duplicating it here. No need to
> consult manual when stopping container.
>
> Things were reordered to group stop/terminate/destroy commands. They do
> same, but with different nuances.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/80169?email_source=notifications&email_token=AAEZNI23LM57XO22RH7DDILRE3OR5A5CNFSM4KVWU6W2YY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCXCXNEQ#discussion_r384782585>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNIY7R2OBVCY2SP6GNNDRE3OR5ANCNFSM4KVWU6WQ>
> .
>
