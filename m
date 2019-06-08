From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: move zsh setopt
Date: Sat, 08 Jun 2019 18:53:33 +0000
Message-ID: <58012.rc291816163@nixpkgs.nixlore.dev>
In-Reply-To: <58012.rc291815309@nixpkgs.nixlore.dev>
References: <58012@nixpkgs.nixlore.dev> <58012.rc291815309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58012#discussion_r291816163
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -131,6 +131,15 @@
>        and <option>services.limesurvey.virtualHost</option> options.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      The setopt declarations will be evaluated at the end of zshrc, so any code in interactiveShellInit,
> +      loginShellInit and promptInit may break if it relies on those options being set.

Thanks, updated PR.
