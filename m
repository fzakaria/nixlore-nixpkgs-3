From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 20:16:18 +0000
Message-ID: <75435.rc426300327@nixpkgs.nixlore.dev>
In-Reply-To: <75435.rc426298982@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.rc426298982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426300327
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/default.nix b/pkgs/tools/security/fprintd/default.nix
> @@ -1,43 +1,67 @@
> [...]
> +    perl
> +    gettext
> +    gtk-doc
> +    libxslt
> +    dbus
> +    docbook-xsl-nons
> +    docbook_xml_dtd_412
> +  ] ++ (with python3.pkgs; [

I added the TODO, I've tried to move it, but it breaks things. Out of curiosity, what would be the requirement to accomplish such modification ? I have the feeling that I should disable the tests from the buildPhase, and write a custom `checkPhase` right ?
