From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 21:19:37 +0000
Message-ID: <63821.rc297871342@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc297867638@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc297867638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297871342
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpsec/default.nix b/pkgs/tools/networking/ntpsec/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  hardeningEnable = [ "pie" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.ntpsec.org/;
> +    description = "A secure, hardened, and improved implementation of Network Time Protocol derived from NTP Classic";
> +    license = with licenses; [ cc-by-40 bsd2 bsd3 mit ntp ];
> +    maintainers = [ maintainers.georgyo ];
> +    platforms = platforms.linux;

The package itself can be built for most [unix platforms](https://docs.ntpsec.org/latest/build.html#unix). I think the author is just trying to say it's only verified on linux for now.
