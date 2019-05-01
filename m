From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docui: init at 1.0.3
Date: Wed, 01 May 2019 16:13:42 +0000
Message-ID: <60616.rc280122578@nixpkgs.nixlore.dev>
In-Reply-To: <60616.rc280094427@nixpkgs.nixlore.dev>
References: <60616@nixpkgs.nixlore.dev> <60616.rc280094427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60616#discussion_r280122578
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/docui/default.nix b/pkgs/tools/misc/docui/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "TUI Client for Docker";
> +    homepage = https://github.com/skanehira/docui;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.aethelz ];
> +    platforms = platforms.linux;
> +  };
> +}

> Re-indent? I checked a few packages, and tried to follow the same conventions. Should I use tabs instead of spaces?

:man_facepalming: I think GitHub changed something, but I can clearly see a few spaces before the first line `{ stdenv, buildGoModule, fetchFromGitHub }:` but I cannot see a space when I try to select the code. Never mind then.

http://i.imgur.com/C5CkA0I.png




> Also, is it okay to add you as a package maintainer for the time being?

I'm the default maintainer for all Go packages ([no need to add me explicitly](https://github.com/NixOS/nixpkgs/blob/0a1ed299f443f31bd5d0b849540002a5f15104c1/pkgs/development/go-modules/generic/default.nix#L198)), but some help would be nice if you can commit to that.
