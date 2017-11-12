From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: pdf-tools binary server no longer installed
Date: Sun, 12 Nov 2017 13:53:17 +0000
Message-ID: <28468.c343738801@nixpkgs.nixlore.dev>
In-Reply-To: <28468@nixpkgs.nixlore.dev>
References: <28468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28468#issuecomment-343738801
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, finally, I think it's fairly easy to demonstrate that, in fact, the binary is being installed:
```
bash-4.4$ ls /nix/store | egrep pdf-tools
1lzkq4k7i262f0f23gdz6n5ggrs460md-emacs-pdf-tools-0.70
74nncnndpz9a9jnlk7l3jirgj3mqiiq7-emacs-pdf-tools-0.70.drv
w47vcbb479ihgjli2r7drg3w9zxpf3fx-emacs-pdf-tools-0.70
xadqdrpi5x0zh6cy79ls75yh1wc4hrlr-emacs-pdf-tools-0.70.drv
bash-4.4$ find /nix/store/1lzkq4k7i262f0f23gdz6n5ggrs460md-emacs-pdf-tools-0.70 -name epdfinfo
/nix/store/1lzkq4k7i262f0f23gdz6n5ggrs460md-emacs-pdf-tools-0.70/share/emacs/site-lisp/elpa/pdf-tools-0.70/epdfinfo
```

So ultimately I believe this is more of an issue of your configuration.
