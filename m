From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] nixos-doc: add reviewing contributions chapter
Date: Mon, 26 Sep 2016 10:30:15 +0000
Message-ID: <18972.rc80447772@nixpkgs.nixlore.dev>
In-Reply-To: <18972.patch.bf86f9f016e8@nixpkgs.nixlore.dev>
References: <18972@nixpkgs.nixlore.dev> <18972.patch.bf86f9f016e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18972#discussion_r80447772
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

I don't think most people do that. The outputs are available in `result/bin/*` or `result-bin/bin/*` when running `nix-build`. `nox-review` also prints the full derivation paths.

I think we should encourage people to add a postInstallCheck phase to improve the consistency of this test.
