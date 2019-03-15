From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Fri, 15 Mar 2019 01:07:06 +0000
Message-ID: <57519.rc265820370@nixpkgs.nixlore.dev>
In-Reply-To: <57519.patch.52299bccf5a5@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev> <57519.patch.52299bccf5a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#discussion_r265820370
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
> @@ -0,0 +1,192 @@
> [...]
> +
> +          <note><para><emphasis role="strong">Only</emphasis> the latter
> +          (${mkScOption "ExecStart"}) will be used if
> +          ${mkScOption "RootDirectoryStartOnly"} is enabled.</para></note>
> +
> +          <note><para>Also, the store paths listed in <option>path</option> are
> +          <emphasis role="strong">not</emphasis> included in the closure as
> +          well as paths from other options except those listed

I don't understand why not. I place into `path` things, that are queries by service in runtime, exactly because those are not present in closure of ExecStart.

Agree about other variables.
