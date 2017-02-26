From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Sun, 26 Feb 2017 14:08:57 +0000
Message-ID: <22764.rc103105527@nixpkgs.nixlore.dev>
In-Reply-To: <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r103105527
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/replace-modules.xml b/nixos/doc/manual/development/replace-modules.xml
> @@ -0,0 +1,63 @@
> [...]
> +
> +<para>Modules that are imported can also be disabled.  The option
> +  declarations and config implementation of a disabled module will be
> +  ignored, allowing another to take it's place.  This can be used to
> +  import a set of modules from another channel while keeping the rest
> +  of the system on a stable release.</para>
> +<para><literal>disabledModules</literal> is a top level attribute like
> +  <literal>options</literal> and <literal>config</literal>.  It

follow-up: mention `imports`, as `options` and `config` are both valid arguments of modules.

follow-up: I would not be surprised that there is another part of the documentation which list all these special attribtues, in which case we should add `disableModules` into it.
