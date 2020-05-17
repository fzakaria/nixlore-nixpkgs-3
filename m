From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 20:36:42 +0000
Message-ID: <75435.rc426302256@nixpkgs.nixlore.dev>
In-Reply-To: <75435.rc426298982@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.rc426298982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426302256
X-GitHub-Login: jtojnar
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

Ideally, you would figure out how to fix the tests – often it is just a matter of running them inside dbus session:

https://github.com/NixOS/nixpkgs/blob/4b4e2b390ae53e1213081504b201a8e0e2e566f7/pkgs/applications/networking/calls/default.nix#L69-L76

(not all these lines necessary)

but `checkPhase = ":";` (`:` = shell null command) with a `TODO` comment would work too.
