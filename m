From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 1.0.M1h-alpha -> 1.0.M1j-alpha
Date: Wed, 29 Apr 2020 01:35:01 +0000
Message-ID: <85940.rc417021049@nixpkgs.nixlore.dev>
In-Reply-To: <85940.rc414936162@nixpkgs.nixlore.dev>
References: <85940@nixpkgs.nixlore.dev> <85940.rc414936162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85940#discussion_r417021049
X-GitHub-Login: virusdave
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

> @virusdave @worldofpeace
> Sorry to butt in, but could/would someone help me understand the nix hashing here better? When I try to compute it using `shasum` (which is what we use for the ucm homebrew formula), I get a different result from any of the above:
> 
> ```
> $ wget https://github.com/unisonweb/unison/releases/download/release/M1j/unison-linux64.tar.gz
> $ shasum -a 256 unison-linux64.tar.gz 
> 4e85a8f050b2673d92677bf57a0eab0fe6dda9e498c1bcc1aee3b20248a7ebf6  unison-linux64.tar.gz

```
$ nix-hash --to-base16 --type sha256 1xpblx405cp3mv0vrhcqwjlxvrhgmc77mxbvcy93srxja3qai1af

4e85a8f050b2673d92677bf57a0eab0fe6dda9e498c1bcc1aee3b20248a7ebf6


$ nix-hash --to-base32 --type sha256 4e85a8f050b2673d92677bf57a0eab0fe6dda9e498c1bcc1aee3b20248a7ebf6 

1xpblx405cp3mv0vrhcqwjlxvrhgmc77mxbvcy93srxja3qai1af
```

They match :)
