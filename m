From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 15 Feb 2017 23:48:04 +0000
Message-ID: <22764.rc101413530@nixpkgs.nixlore.dev>
In-Reply-To: <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r101413530
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/replace-modules.xml b/nixos/doc/manual/development/replace-modules.xml
> @@ -0,0 +1,36 @@
> [...]
> +        xmlns:xi="http://www.w3.org/2001/XInclude"
> +        version="5.0"
> +        xml:id="sec-replace-modules">
> +
> +<title>Replace Modules</title>
> +
> +<para>It's also possible to disable modules allowing the
> +  implementation to be replaced.  This can be used to import a set of

Can you clarify what does it mean. Is that supposed to replace only all option definitions?

Note that `implementation` is still used in many modules as a comment above the `config` attribute, as the `interface` is used above the `options` attributes.  The proper names are `options definitions` and `option declarations`, respectively for `config` and `options` attribute sets.
