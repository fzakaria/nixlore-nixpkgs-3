From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manual: document ways of obtaining source hashes
Date: Fri, 11 Jan 2019 05:46:38 +0000
Message-ID: <53785.rc247008684@nixpkgs.nixlore.dev>
In-Reply-To: <53785.patch.2898377cd9f8@nixpkgs.nixlore.dev>
References: <53785@nixpkgs.nixlore.dev> <53785.patch.2898377cd9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53785#discussion_r247008684
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
> @@ -876,6 +876,107 @@ src = fetchFromGitHub {
> [...]
> +     would be replace hash with a fake one and rebuild. Nix build will fail and
> +     error message will contain wanted hash.
> +    </para>
> +   </listitem>
> +  </itemizedlist>
> +
> +  <section xml:id="sec-source-hashes-security">
> +   <title>Obtaining hashes securely</title>

Maybe note that the threat model discussed here is MITM close to the developer's network?

Whatever you do, MITM close to the server side (or a succesful server intruder) can even get a «valid» certificate via DV…
