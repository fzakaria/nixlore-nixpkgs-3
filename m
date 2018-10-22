From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlformat: init at 0.8
Date: Mon, 22 Oct 2018 13:22:22 +0000
Message-ID: <48823.c431834104@nixpkgs.nixlore.dev>
In-Reply-To: <48823@nixpkgs.nixlore.dev>
References: <48823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48823#issuecomment-431834104
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR about Emacs, I managed to make it work this way:

- I added `shellHook = "export OCAMLFORMAT_LOCATION=${ocamlformat}";` to my `default.nix`
- And the following to my `.emacs`:
   ```
  (setq ocamlformat-location (getenv "OCAMLFORMAT_LOCATION"))
  (when (> (length ocamlformat-location) 0)
    (add-to-list 'load-path (concat ocamlformat-location "/share/emacs/site-lisp"))
    (require 'ocamlformat)
    (add-hook 'tuareg-mode-hook
              (lambda () (add-hook 'before-save-hook 'ocamlformat-before-save))))
   ```

It's probably not very idomatic Nix, can this be adapted to be useful to everyone?
