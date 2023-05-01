From: "dryya" <dryya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MIME-type association: Calibre regularly makes itself the default application
Date: Mon, 01 May 2023 18:32:35 +0000
Message-ID: <85587.c1530052174@nixpkgs.nixlore.dev>
In-Reply-To: <85587@nixpkgs.nixlore.dev>
References: <85587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85587#issuecomment-1530052174
X-GitHub-Login: dryya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for stalebot: I'm still encountering this issue / this is important to me.

I can't seem to find where calibre is being set as the default: it's not in `~/.config/mimeapps.list`, and `/etc/xdg/mimeapps.list` doesn't exist.

For now, an easy workaround is to set
`xdg.mimeApps.defaultApplications."application/vnd.oasis.open document.text" = "writer.desktop";` in one's home manager config.
