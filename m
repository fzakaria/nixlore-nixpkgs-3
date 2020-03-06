From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] specialisation: replace nesting with named configurations
Date: Fri, 06 Mar 2020 14:40:07 +0000
Message-ID: <81848.rc388939463@nixpkgs.nixlore.dev>
In-Reply-To: <81848.patch.ec2d28e3233c@nixpkgs.nixlore.dev>
References: <81848@nixpkgs.nixlore.dev> <81848.patch.ec2d28e3233c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81848#discussion_r388939463
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -72,6 +72,38 @@
> [...]
> +
> +<programlisting>{
> +specialisation.example-sub-configuration = {
> +  inheritParentConfig = false;
> +  configuration = {
> +    ...
> +  };
> +};</programlisting>

Aren't the examples wrong way around here? I was under impression `nesting.clone` would be based on the parent configuration, with `nesting.children` starting from a blank slate.
