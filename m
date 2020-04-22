From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] The systemd unit for k3s should differ between agents and servers
Date: Wed, 22 Apr 2020 21:38:14 +0000
Message-ID: <85813.c618054475@nixpkgs.nixlore.dev>
In-Reply-To: <85813@nixpkgs.nixlore.dev>
References: <85813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85813#issuecomment-618054475
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good suggestion. Will make that change tomorrow.

Den ons 22 apr. 2020 23:29lewo <notifications@github.com> skrev:

> *@nlewo* commented on this pull request.
>
> Thanks for this contribution!
> I just added a minor comment but lgtm otherwise;)
> ------------------------------
>
> In nixos/modules/services/cluster/k3s/default.nix
> <https://github.com/NixOS/nixpkgs/pull/85813#discussion_r413346067>:
>
> > @@ -81,8 +81,8 @@ in
>
>        after = mkIf cfg.docker [ "docker.service" ];
>
>        wantedBy = [ "multi-user.target" ];
>
>        serviceConfig = {
>
> -        # Taken from https://github.com/rancher/k3s/blob/v1.17.4+k3s1/contrib/ansible/roles/k3s/node/templates/k3s.service.j2
>
> -        Type = "notify";
>
> +        # Extracted from the content served at https://get.k3s.io
>
> ⬇️ Suggested change
>
> -        # Extracted from the content served at https://get.k3s.io
>
> +        # See https://github.com/rancher/k3s/blob/dddbd16305284ae4bd14c0aade892412310d7edc/install.sh#L197
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/85813#pullrequestreview-398603406>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAG5LFCNEXTAQNK7Y7RI5LRN5OVJANCNFSM4MOQMDJQ>
> .
>
