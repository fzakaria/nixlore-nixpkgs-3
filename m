From: "wengxt" <wengxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx input method do not work on unstable and 16.03
Date: Tue, 22 Mar 2016 19:26:55 +0000
Message-ID: <14019.c199975128@nixpkgs.nixlore.dev>
In-Reply-To: <14019@nixpkgs.nixlore.dev>
References: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-199975128
X-GitHub-Login: wengxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with you 100%, and I have proposed that solution before, but it was rejected by the GTK maintainers because it breaks compatibility with upstream GTK.

Or simply provides a wrapper script that calls gtk-query-im-modules-{2,3}.0 to generate a temp file and set GTK_IM_MODULE_FILE correspondingly for all gtk application.. I used this method for bundled firefox under ChakraOS when it still used bundle for gtk app.

> That is not possible in Nix; each build is completely isolated. I don't have this problem with ibus, but I also have the XIM method enabled, which is probably why it works.

Probably, but just FYI, XIM is extremely outdated (90s), buggy (synchronous call everywhere, can easily freeze app if input method server quits), unmaintained (many TODOs in source which is never implemented for years), and lacks of important features comparing with what an native im module can provides, e.g. surrounding text support which is commonly used in Japanese input method.
