From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/environment: make default shell aliases overridable
Date: Sun, 25 Mar 2018 20:25:09 +0000
Message-ID: <28072.rc176952775@nixpkgs.nixlore.dev>
In-Reply-To: <28072.patch.d0511d242889@nixpkgs.nixlore.dev>
References: <28072@nixpkgs.nixlore.dev> <28072.patch.d0511d242889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28072#discussion_r176952775
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -107,14 +107,28 @@ in
> [...]
> +
> +        <note><para>
> +        The defaults are there only as a suggestion and disappear when any alias is set.
> +        To include the default aliases in your configuration use:
> +        `
> +        environment.shellAliases = {
> +          gst = "git status";
> +        } // options.environment.shellAliases.default;

Nitpick: would be better to use
```nix
environment.shellAliases = options.environment.shellAliases.default // {
  gst = "git status";
}
```

because otherwise the default aliases would override your customized ones.
