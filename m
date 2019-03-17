From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: firefox/wrapper.nix: make firefox wrapper configurable by the user
Date: Sun, 17 Mar 2019 17:05:10 +0000
Message-ID: <57554.rc266248864@nixpkgs.nixlore.dev>
In-Reply-To: <57554.rc266204111@nixpkgs.nixlore.dev>
References: <57554@nixpkgs.nixlore.dev> <57554.rc266204111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57554#discussion_r266248864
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

I'm not sure that is true. First of all I would assume (but don't know for sure), that a link like https://addons.mozilla.org/firefox/downloads/file/1189923/noscript_security_suite-latest-fx.xpi links to a specific version (despite having latest in the filename, as there is also a specific fileid).

And even if that isn't the case, there is this: https://github.com/mozilla/policy-templates/issues/207

Have you tried this with an addon that updated afterwards?
