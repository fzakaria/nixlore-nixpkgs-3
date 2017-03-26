From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression on 17.03: firefox 52 tabs keep on crashing
Date: Sun, 26 Mar 2017 17:41:51 +0000
Message-ID: <24295.c289301380@nixpkgs.nixlore.dev>
In-Reply-To: <24295@nixpkgs.nixlore.dev>
References: <24295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24295#issuecomment-289301380
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems related:
```
[nix-shell:~]$ find /nix/store/2pi1m4cwpk202kqrd4hjr176zfipjg1s-firefox-unwrapped-52.0.1/ -name '*.so' | xargs ldd
/nix/store/2pi1m4cwpk202kqrd4hjr176zfipjg1s-firefox-unwrapped-52.0.1/lib/firefox-52.0.1/libxul.so:
	libmozsandbox.so => not found
	liblgpllibs.so => not found
/nix/store/2pi1m4cwpk202kqrd4hjr176zfipjg1s-firefox-unwrapped-52.0.1/lib/firefox-52.0.1/libmozavcodec.so:
	libmozavutil.so => not found
<snipped>
```
working on a patch
