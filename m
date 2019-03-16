From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: firefox/wrapper.nix: make firefox wrapper configurable by the user
Date: Sat, 16 Mar 2019 15:05:48 +0000
Message-ID: <57554.rc266204111@nixpkgs.nixlore.dev>
In-Reply-To: <57554.patch.38698268c2ab@nixpkgs.nixlore.dev>
References: <57554@nixpkgs.nixlore.dev> <57554.patch.38698268c2ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57554#discussion_r266204111
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -654,6 +654,68 @@ overrides = self: super: rec {
> [...]
> +</programlisting>
> +    Notice that <literal>extraPolicies</literal> uses nix syntax, which will
> +    get converted to json internally for the policies.json file.
> +   </para>
> +
> +   <para>
> +    The policies framework can be used to enforce the installation of
> +    extensions as follows:

Before showing how to install extensions, we should list the caveats:

- installs into user dir, no automatic unintallation
- **no upgrades** which will be a dealbreaker to most
