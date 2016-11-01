From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Tue, 01 Nov 2016 16:18:00 +0000
Message-ID: <18380.rc85963198@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85963198
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.xml b/nixos/doc/manual/development/option-declarations.xml
> @@ -65,4 +65,68 @@ options = {
> [...]
> +
> +  <para>Extended option types can be used for <literal>enum</literal> options
> +    that affects multiple modules, or as an alternative to related
> +    <literal>enable</literal> options.</para>
> +
> +  <para>As an example, we will take the case of a service
> +    <literal>foo</literal>, that has multiple backends: <literal>bar</literal>
> +    and <literal>baz</literal>.

foo, bar, and baz might not be easy to follow, maybe taking a concrete example might help get a better understanding of the feature provided by extensible option types.

For examples:
- service: audio; backends: alsa, pulseaudio.
- service: webserver; backends: apache, nginx.
- service: init-system; backends: upstart, systemd, initd.
- service: display manager; backends: kdm, slim.
