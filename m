From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlformat: init at 0.8
Date: Tue, 23 Oct 2018 06:09:45 +0000
Message-ID: <48823.r167225425@nixpkgs.nixlore.dev>
In-Reply-To: <48823@nixpkgs.nixlore.dev>
References: <48823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48823#pullrequestreview-167225425
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried with emacs and the following:

~~~
  (add-to-list 'load-path "~/.nix-profile/share/emacs/site-lisp")
  (require 'ocamlformat)
  (add-hook 'tuareg-mode-hook (lambda () (add-hook 'before-save-hook 'ocamlformat-before-save)))
~~~

This works well after globally installing `ocamlformat`. The situation is similar for other tools (merlin, ocp-indent…).
