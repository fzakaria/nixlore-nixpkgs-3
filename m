From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make enabling SSL port-specific
Date: Tue, 01 Aug 2017 18:39:42 +0000
Message-ID: <27426.c319459566@nixpkgs.nixlore.dev>
In-Reply-To: <27426@nixpkgs.nixlore.dev>
References: <27426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27426#issuecomment-319459566
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missed that :) ok, :+1: :+1: :+1: from me!

On Tue, Aug 1, 2017, 7:26 PM Michele Guerini Rocco <notifications@github.com>
wrote:

> *@rnhmjoj* commented on this pull request.
> ------------------------------
>
> In nixos/modules/services/web-servers/nginx/default.nix
> <https://github.com/NixOS/nixpkgs/pull/27426#discussion_r130672533>:
>
> >            + ";";
>
> +        redirectListen = filter (x: !x.ssl) defaultListen;
>
> There is an assert:
>
>        assertion = all (conf: with conf; forceSSL -> addSSL) (attrValues virtualHosts);
>        message = ''
>           Option services.nginx.virtualHosts.<name>.forceSSL requires
>           services.nginx.virtualHosts.<name>.addSSL set to true.
>         '';
>
> —
> You are receiving this because you commented.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/27426#discussion_r130672533>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlvsu2EqAAkYf6_wCJMO9umVtp38Aks5sT1_TgaJpZM4OZWMq>
> .
>
