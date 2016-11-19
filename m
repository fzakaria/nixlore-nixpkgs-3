From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: init
Date: Sat, 19 Nov 2016 02:16:27 +0000
Message-ID: <20429.rc88769757@nixpkgs.nixlore.dev>
In-Reply-To: <20429.patch.db50ae78d0f2@nixpkgs.nixlore.dev>
References: <20429@nixpkgs.nixlore.dev> <20429.patch.db50ae78d0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20429#discussion_r88769757
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
> @@ -0,0 +1,84 @@
> [...]
> +      allowRemoteGuiRpc = mkOption {
> +        type = types.bool;
> +        default = false;
> +        example = true;
> +        description = ''
> +          If set to true, any remote host can connect to and control this BOINC
> +          client (subject to password authentication). If instead set to false,
> +          only the hosts listed in $dataDir/remote_hosts.cfg will be allowed to

If you intend the value of `dataDir` to be included here, `$dataDir` won't do it. Either use `${...}` or simply add something like `<varname>foo</varname>` or whichever docbook markup element you find appropriate.
