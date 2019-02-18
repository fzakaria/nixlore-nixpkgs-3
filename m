From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 needs boltd for Thunderbolt 3 support
Date: Mon, 18 Feb 2019 05:46:53 +0000
Message-ID: <55938.c464593791@nixpkgs.nixlore.dev>
In-Reply-To: <55938@nixpkgs.nixlore.dev>
References: <55938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55938#issuecomment-464593791
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try to add `--verbose` flag to the asciidoc command in the meson file (I recommend setting `src` to the local checkout of the project in question).

As for the second error, Meson only calls `pkexec` when it fails to write to install destination, which means that some `install_dir` is probably wrong.
