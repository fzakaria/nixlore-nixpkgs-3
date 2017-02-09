From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 10:51:06 +0000
Message-ID: <22586.rc100279451@nixpkgs.nixlore.dev>
In-Reply-To: <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100279451
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -177,6 +177,21 @@ let
> [...]
> +    ${concatMapStrings (allowed:
> +      if (allowed.useIPv4 || allowed.usedIPv6) then (
> +        (if allowed.useIPv4 then (
> +           if allowed.useIPv6 then ("ip46tables -A nixos-fw ") else ("iptables -A nixos-fw ")
> +        ) else (
> +           "ip6tables -A nixos-fw "
> +        ))
> +        + (if (allowed.source != "") then (" --source " + allowed.source) else "")

Please use `optionalString` and string interpolation in all instances instead of `if` clauses and `+`

ex.:
```
${optionalString (allowed.source != "") " --source ${allowed.source}"}
```
