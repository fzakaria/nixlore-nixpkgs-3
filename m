From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Sat, 01 Jul 2017 18:17:27 +0000
Message-ID: <26924.rc125166559@nixpkgs.nixlore.dev>
In-Reply-To: <26924.rc124553460@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev> <26924.rc124553460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#discussion_r125166559
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
> @@ -1,76 +1,103 @@
> [...]
>  
> -  # Building
> -  preConfigure = ''
> -    cd build/
> +  # Regenerate the configure script.
> +  # Unnecessary? But the build breaks without this.
> +  autoreconfPhase = ''
> +    (cd opensmalltalk-vm/platforms/unix/config && make)

@lukego A subshell is great if you want to accomplish that (and certainly better than the replacement with pushhd and popd), but I am and wasn't sure whether the different phases run within the same shell process and whether or not they run from the same directory. I wouldn't expect the phase's execution semantics to be dependent on the other phases having run, which is what you seem to imply. If this is true, then I would consider it a design flaw. So, are you absolutely sure that you need it?
