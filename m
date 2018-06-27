From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Wed, 27 Jun 2018 12:41:02 +0000
Message-ID: <38991.c400657551@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-400657551
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configure your environment as follows:

* Set `$LOCALE_ARCHIVE_2_27` to the path `"${glibcLocales}/lib/locale/locale-archive"`. You can find out what `glibcLocales` is by running:

      $ nix-build --no-out-link "<nixpkgs>" -A glibcLocales
      /nix/store/m53mq2077pfxhqf37gdbj7fkkdc1c8hc-glibc-locales-2.27

* Set `$LOCALE_ARCHIVE_2_11` to the path of your system's locale.

You can also set both variables to paths into the Nix store, if you prefer. See https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-384238296 for an example.
