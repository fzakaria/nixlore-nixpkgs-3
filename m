From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Fri, 08 Jun 2018 06:11:29 +0000
Message-ID: <39536.c395658325@nixpkgs.nixlore.dev>
In-Reply-To: <39536@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#issuecomment-395658325
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could iterate through that dir using builtins.readDir
"${pks.iproute}/etc/iproute2/". That will give you an attrset where the
key/name is the filename and the value is the type of the dir.

On Fri, 8 Jun 2018, 05:37 Matthieu Coudron, <notifications@github.com>
wrote:

> That sounds better, I don't think we need to have a configurable path. But
> I think this should be done by nixos so the module may still make sense.
> While I am just interested in rt_tables the other files in etc/iproute2/
> should be copied too.
> Is there a way to do this
>
> environment.etc."iproute2/rt_tables" = {
>   text = (lib.fileContents "${pkgs.iproute}/etc/iproute2/rt_tables") + '' any extras '';
>   mode = "0644";
> };
>
> but for the whole ${pkgs.iproute}/etc/iproute2 folder ?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/39536#issuecomment-395636317>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAm_dCncuDhWMizQbIZG8VfK-X940oNLks5t6fFlgaJpZM4Tk6yt>
> .
>
