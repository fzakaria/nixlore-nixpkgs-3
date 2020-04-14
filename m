From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.flannel: port to python, unbreak
Date: Tue, 14 Apr 2020 21:55:11 +0000
Message-ID: <85252.rc408459459@nixpkgs.nixlore.dev>
In-Reply-To: <85252@nixpkgs.nixlore.dev>
References: <85252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85252#discussion_r408459459
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/flannel.nix b/nixos/modules/services/networking/flannel.nix
> @@ -144,6 +144,7 @@ in {
>        description = "Flannel Service";
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
> +      requires = [ "network.target" ];

`requires=network.target` is almost never what you want.  systemd even says you should avoid it

just an `after=` is what you want most of the time. Did you need to make this change to make the tests pass?

See the classic https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/ page.
