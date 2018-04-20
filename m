From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grepcidr: Init at 2.0
Date: Fri, 20 Apr 2018 12:02:03 +0000
Message-ID: <38685.rc183027990@nixpkgs.nixlore.dev>
In-Reply-To: <38685.rc182645755@nixpkgs.nixlore.dev>
References: <38685@nixpkgs.nixlore.dev> <38685.rc182645755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38685#discussion_r183027990
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/grepcidr/default.nix b/pkgs/applications/search/grepcidr/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Filter IPv4 and IPv6 addresses matching CIDR patterns";
> +    homepage = http://www.pc-tools.net/unix/grepcidr/;
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;

@dotlambda yes, tested and working with:
 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
