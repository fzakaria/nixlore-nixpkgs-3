From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] nixos-doc: add reviewing contributions chapter
Date: Mon, 26 Sep 2016 21:18:19 +0000
Message-ID: <18972.rc80575641@nixpkgs.nixlore.dev>
In-Reply-To: <18972.rc80447772@nixpkgs.nixlore.dev>
References: <18972@nixpkgs.nixlore.dev> <18972.rc80447772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18972#discussion_r80575641
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/reviewing-contributions.xml b/nixos/doc/manual/development/reviewing-contributions.xml
> @@ -0,0 +1,257 @@
> [...]
> +</screen>
> +      </listitem>
> +    </itemizedlist>
> +  </listitem>
> +  <listitem><para>Running every binary.</para></listitem>
> +  <listitem><para>Checking that the packages using the updated package are building fine.</para>
> +<screen>
> +TODO: add commands

Actually it's called the `installCheckPhase`. It's not widely used but here is an example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/zotero/default.nix#L72-L73
the `checkPhase` is run just after the build (typically some `make test`) and the `installCheckPhase` is run after install
