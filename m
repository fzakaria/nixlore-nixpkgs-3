From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] nixos/journald: add namespaces option
Date: Tue, 06 Oct 2026 17:27:38 +0000
Message-ID: <570239.rc4198431863@nixpkgs.nixlore.dev>
In-Reply-To: <570239.rc4197154825@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev> <570239.rc4197154825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239#discussion_r4198431863
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006172738.VHBTJiVr6QXDTRuIBUgh6d-PWaJx3foEAhdoDlJERmw@z>

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -60,9 +60,46 @@ in
> [...]
> +      );
> +    };
>    };
>  
>    config = {
> +    assertions = lib.mapAttrsToList (name: _: {
> +      assertion = builtins.match "[A-Za-z0-9:_.-]+" name != null;
> +      message = "services.journald.namespaces: `${name}` is not a valid journal namespace name.";

Good idea, added that info at the end of the assertion's message.
