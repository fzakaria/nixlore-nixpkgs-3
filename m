From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSConnect GNOME Shell extension unable to find typelib
Date: Tue, 15 May 2018 12:33:58 +0000
Message-ID: <40474.c389150205@nixpkgs.nixlore.dev>
In-Reply-To: <40474@nixpkgs.nixlore.dev>
References: <40474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40474#issuecomment-389150205
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning You would need to wrap the `@DATADIR@/service/daemon.js`, and remove `gjs` from `Exec=` in the `.desktop` and `.service` files.

Hopefully, the upstream will be more packaging friendly, now that the extension is [considered for inclusion into Ubuntu](https://www.omgubuntu.co.uk/2018/05/ubuntu-18-10-gsconnect-extension-by-default).

cc @etu, who tried to package this.
