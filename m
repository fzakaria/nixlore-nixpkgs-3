From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Fri, 13 Dec 2019 14:45:42 +0000
Message-ID: <75054.rc357678228@nixpkgs.nixlore.dev>
In-Reply-To: <75054.patch.c2cf629a20c9@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev> <75054.patch.c2cf629a20c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#discussion_r357678228
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  postFixup = ''
> +    wrapPythonProgramsIn "$out/share/dupeguru" "$out $pythonPath"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "dupeGuru is a cross-platform GUI tool to find duplicate files in a system";
> +    homepage = https://github.com/arsenetar/dupeguru;

We tend to quote URLs these days, see https://github.com/NixOS/rfcs/pull/45
