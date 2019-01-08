From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: 6.4.2 -> 6.8.3
Date: Tue, 08 Jan 2019 08:19:05 +0000
Message-ID: <52765.rc245907543@nixpkgs.nixlore.dev>
In-Reply-To: <52765.rc245873696@nixpkgs.nixlore.dev>
References: <52765@nixpkgs.nixlore.dev> <52765.rc245873696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52765#discussion_r245907543
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
> @@ -186,7 +186,7 @@ in {
>        type = types.attrs;
>        default = {
>          init_config = {};
> -        instances = [ { use-mount = "no"; } ];
> +        instances = [ { use-mount = "false"; } ];

This parameter found in example config https://github.com/DataDog/datadog-agent/blob/master/cmd/agent/dist/conf.d/disk.d/conf.yaml.default#L6
