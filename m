From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Backport breakpointHook [18.09]
Date: Fri, 26 Oct 2018 00:26:15 +0000
Message-ID: <49099.rc228376057@nixpkgs.nixlore.dev>
In-Reply-To: <49099.patch.fcca8103db39@nixpkgs.nixlore.dev>
References: <49099@nixpkgs.nixlore.dev> <49099.patch.fcca8103db39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49099#discussion_r228376057
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -2445,6 +2445,25 @@ addEnvHooks "$hostOffset" myBashFunction
> [...]
> +      breakpointHook
> +     </term>
> +     <listitem>
> +      <para>
> +       This hook will make a build pause instead of stopping
> +       when a failure happen. It prevents nix to cleanup the build
> +       environment immediatly and allows the user to attach
> +       to a build environemnt using the <varname>cntr</varname> command.

`<command>` is probably better suited for this
