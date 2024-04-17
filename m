From: "Undefined01" <Undefined01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fcitx sogou pinyin
Date: Wed, 17 Apr 2024 15:02:19 +0000
Message-ID: <53085.c2061480990@nixpkgs.nixlore.dev>
In-Reply-To: <53085@nixpkgs.nixlore.dev>
References: <53085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53085#issuecomment-2061480990
X-GitHub-Login: Undefined01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the [arch package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=fcitx-sogoupinyin)'s curl 'https://shurufa.sogou.com/linux' | grep -o ".deb" (paraphrasing) isn't directly yielding results for me, tho browsing the sogou web page i am finding a .deb button.
> unfortunately, the .deb yields me a HTTP 403 (outside of china).

It seems the 403 error code is caused by the anti-spider of the website.

Interestingly, when I ran the `curl 'https://shurufa.sogou.com/linux' | grep -o ".deb"` command on my PC in China, it did find a .deb link, but attempting to download from that link resulted in a 403 error. It appears that the .deb download links are dynamically generated on the website and expire shortly after they are created.

I encountered the same HTTP 403 error while trying to build the AUR package on Arch Linux, which seems to be a common issue according to comments on the AUR page. Many users are unable to fetch the .deb due to the website’s anti-spider measures. The walkaround here is downloading the .deb manually and updating the PKGBUILD with the new link.

I don't think we can bypass the anti-spider mechanism easily. However, a Nix package that needs a user-provided .deb resource is acceptable to me. I can ship the .deb with my NixOS configurations and override the package inputs.
