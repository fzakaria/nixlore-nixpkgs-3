From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reredirect: init at 0.2
Date: Sun, 01 Sep 2019 20:45:25 +0000
Message-ID: <62868.rc319774675@nixpkgs.nixlore.dev>
In-Reply-To: <62868.rc319729118@nixpkgs.nixlore.dev>
References: <62868@nixpkgs.nixlore.dev> <62868.rc319729118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62868#discussion_r319774675
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/reredirect/default.nix b/pkgs/tools/misc/reredirect/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Tool to dynamicly reredirect outputs of a running process";
> +    homepage = "https://github.com/jerome-pouiller/reredirect";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.tobim ];
> +    platforms = ["i686-linux" "x86_64-linux" "armv6l-linux" "armv7l-linux" "aarch64-linux"];

That would include MIPS and power ISAs, but this tool does not support them.
