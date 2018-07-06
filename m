From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnu-pw-mgr: init 2.3.2
Date: Fri, 06 Jul 2018 10:24:59 +0000
Message-ID: <43100.rc200613007@nixpkgs.nixlore.dev>
In-Reply-To: <43100.patch.e921aa02b198@nixpkgs.nixlore.dev>
References: <43100@nixpkgs.nixlore.dev> <43100.patch.e921aa02b198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43100#discussion_r200613007
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnu-pw-mgr/default.nix b/pkgs/tools/security/gnu-pw-mgr/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "2.3.2";
> +  src = fetchurl {
> +    url = "http://ftp.gnu.org/gnu/gnu-pw-mgr/${name}.tar.xz";
> +    sha256 = "0x60g0syqpd107l8w4bl213imy2lspm4kz1j18yr1sh10rdxlgxd";
> +  };
> +
> +  buildInputs = [
> +    autogen

`autogen` is not needed to build this, it can be dropped here and above
