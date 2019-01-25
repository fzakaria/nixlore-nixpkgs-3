From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: Add option to include extra plugins
Date: Fri, 25 Jan 2019 15:09:02 +0000
Message-ID: <54562.rc251017390@nixpkgs.nixlore.dev>
In-Reply-To: <54562.rc250877198@nixpkgs.nixlore.dev>
References: <54562@nixpkgs.nixlore.dev> <54562.rc250877198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54562#discussion_r251017390
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -78,6 +83,21 @@ in {
> [...]
> +        default = [ ];
> +        example = literalExample ''
> +          [ "/path/to/plugins.d" ]
> +        '';
> +        description = ''
> +          Extra paths to add to the netdata global "plugins directory"
> +          option.  Useful for when you want to include your own
> +          collection scripts.

@Infinisil Unfortunately it's not a straight forward process.  You can see from this [package I wrote](https://github.com/pjones/phoebe/blob/eab7c456171f0ec0713cea5460cbddc4d74709c5/modules/services/monitoring/plugins.nix) what I had to do to get netdata to run my own plugin.  

Is there a better place than in this option to document the process?  Perhaps if I write a NixOS test that includes a package similar to the one I linked to we can add a reference to it in this option documentation.  What do you think about that?
