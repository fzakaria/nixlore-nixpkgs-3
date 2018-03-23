From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs (gtk?) crashes on `master`
Date: Fri, 23 Mar 2018 12:26:12 +0000
Message-ID: <37696.c375649417@nixpkgs.nixlore.dev>
In-Reply-To: <37696@nixpkgs.nixlore.dev>
References: <37696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37696#issuecomment-375649417
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah, that looks very much like the shared-mime-info issue from #36312. I guess we need to patch GLib after all. I do not understand how it worked before, though – it should have been always required accoding to https://github.com/GNOME/gdk-pixbuf/blob/e48c4d5d69bed5b93a1cc63df21ff97dcecc658c/meson.build#L189.
