From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: unpacks from remote if filename contains colon / --force-local should be default
Date: Wed, 26 Dec 2018 12:46:51 +0000
Message-ID: <44213.c449961927@nixpkgs.nixlore.dev>
In-Reply-To: <44213@nixpkgs.nixlore.dev>
References: <44213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44213#issuecomment-449961927
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at this again and the hard part seems to be updating all of the documentation (with the approach of "just patch it out entirely unless `gnutarRemote = true`"). There are things in the info pages (generated from `tar.texi`) that refer to remote magtape servers, remote files, rmt, rsh, and `HOSTNAME:file` syntax. I assume the `--rmt-command=` and `--rsh-command=` options would also need to be removed, because it looks like the `:` syntax is the only way to specify a remote host.

If we want to stay with GNU Tar, andir's original `--allow-remote` approach would make the documentation updates much more manageable, because the remote server functionality would remain in tar.

In any case, updating the `--help` would break the translations that come with `tar` and thus show some English text in non-English locales for parts of `--help`.
