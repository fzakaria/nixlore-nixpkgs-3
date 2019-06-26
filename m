From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 22:20:42 +0000
Message-ID: <63821.rc297889811@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc297867638@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc297867638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297889811
X-GitHub-Login: georgyo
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

This is another thing copied from the [ntp package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/ntp/default.nix). Which seemed like a good starting point for NTPsec.

As @jonringer said,  NTPsec is tested on a great many platforms, including macos and freebsd as well as both big endian and little endian systems. The full list of upstream tests can be found here: https://gitlab.com/NTPsec/ntpsec/blob/master/.gitlab-ci.yml

So while it should work fine on other systems,  I only have the ability to test on linux.
