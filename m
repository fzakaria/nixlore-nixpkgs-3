From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 1.0.M1h-alpha -> 1.0.M1j-alpha
Date: Sat, 25 Apr 2020 13:30:32 +0000
Message-ID: <85940.rc415063559@nixpkgs.nixlore.dev>
In-Reply-To: <85940.rc414936162@nixpkgs.nixlore.dev>
References: <85940@nixpkgs.nixlore.dev> <85940.rc414936162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85940#discussion_r415063559
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -4,18 +4,18 @@
> [...]
> -      sha256 = "0iivm5gmbk0fq0zr3lvck6p1c2i7i54l3rf70z677529w9irzchp";
> +      sha256 = "1pvdjmasgl22inbr8nlizsg8s5zagn8bzwhaxqmwafkpsskz0hsg";
>      }
>    else
>      fetchurl {
>        url = "https://github.com/unisonweb/unison/releases/download/release/${milestone_id}/unison-linux64.tar.gz";
> -      sha256 = "0fb84c1yn8pidflh7kq696j3v4blkvbk1fsqp36h30p7vv676yci";
> +      sha256 = "0ybs7y7p4wlhzl3vsn60wx9icf8pv09g2r6qcr2pyar76vd142sw";

Oh. I had done `nix-prefetch-url --unpack https://github.com/unisonweb/unison/releases/download/release/M1j/unison-linux64.tar.gz`, which resulted in a different hash. When should you use `--unpack` and when shouldn't you? I tried finding more information on this and couldn't find much. I think that I did the same for the Darwin file, so maybe that needs to change too? But it worked fine for me when I ran it locally.
