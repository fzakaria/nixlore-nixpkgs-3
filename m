From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Thu, 07 Mar 2019 11:26:16 +0000
Message-ID: <56789.rc263341402@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262402487@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262402487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263341402
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
> @@ -284,33 +375,17 @@ in
> [...]
> -        ''}
> -
> -        ${optionalString top.flannel.enable ''
> -          while [ ! -f ${cfg.certs.flannelClient.cert} ]; do sleep 1; done
> -          echo "Restarting flannel..." >&1
> -          systemctl restart flannel
> -        ''}
> +        if [ y = $do_restart ]; then

Fine by me then.
