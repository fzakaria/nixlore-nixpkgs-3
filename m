From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: move zsh setopt
Date: Sat, 08 Jun 2019 18:20:54 +0000
Message-ID: <58012.rc291815273@nixpkgs.nixlore.dev>
In-Reply-To: <58012.patch.82ad143a5123@nixpkgs.nixlore.dev>
References: <58012@nixpkgs.nixlore.dev> <58012.patch.82ad143a5123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58012#discussion_r291815273
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -131,6 +131,15 @@
> [...]
>     </listitem>
> +   <listitem>
> +    <para>
> +      The setopt declarations will be evaluated at the end of zshrc, so any code in interactiveShellInit,
> +      loginShellInit and promptInit may break if it relies on those options being set.
> +    </para>
> +    <para>
> +      All options can be referenced using <xref linkend="opt-programs.zsh.setOptions" />.

This doesn't need to be a part of the changelog and can be removed. I meant with the sentence that the documentation for `loginShellInit`, `interactiveShellInit` etc can be referenced here using the `xref` tag :)
