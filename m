From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Fri, 30 Mar 2018 09:36:52 +0000
Message-ID: <27688.rc178263594@nixpkgs.nixlore.dev>
In-Reply-To: <27688.patch.c1bed05e3417@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev> <27688.patch.c1bed05e3417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#discussion_r178263594
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -185,33 +179,58 @@ let
> [...]
> +                    via = optionalString (route.via != null) ''via "${route.via}"'';
> +                    options = concatStrings (mapAttrsToList (name: val: "${name} ${val} ") route.options);
> +                  in
> +                  ''
> +                     echo "${cidr}" >> $state
> +                     echo -n "adding route ${cidr}... "
> +                     if out=$(ip route add "${cidr}" ${options} ${via} dev "${i.name}" 2>&1); then
> +                       echo "done"

I don't know... maybe retrying a few times with a loop before giving up?
