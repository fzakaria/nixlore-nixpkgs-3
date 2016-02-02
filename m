From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mnemosyne-2.3.2 missing locale
Date: Tue, 02 Feb 2016 15:10:37 +0000
Message-ID: <12763.c178624333@nixpkgs.nixlore.dev>
In-Reply-To: <12763@nixpkgs.nixlore.dev>
References: <12763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12763#issuecomment-178624333
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround is just to do the following.
`chmod u+w /nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/share/`
`mkdir /nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/share/locale`

Note that the locale files _are_ include in the package, just not where `mnemosyne` expects them.

> $ find /nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/ | grep LC_MESSAGES
> /nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/share/locale/pl/LC_MESSAGES
> /nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/share/locale/pl/LC_MitESSAGES/mnemosyne.mo
> /nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/share/locale/uk/LC_MESSAGES
> /nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/share/locale/uk/LC_MESSAGES/mnemosyne.mo
> /nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/share/locale/nb/LC_MESSAGES
> /nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/share/locale/nb/LC_MESSAGES/mnemosyne.mo
> /nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/lib/python2.7/site-packages/nix/store/nybksyr37aakvc6cky7q6zr9chfhz042-python2.7-mnemosyne-2.3.2/share/locale/fa/LC_MESSAGES

[snipped]
