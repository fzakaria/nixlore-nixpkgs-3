From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs: too many subdirs included in load-path
Date: Thu, 14 Mar 2019 05:15:59 +0000
Message-ID: <57622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57622
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Emacs load-path includes too many subdirs, causing potential errors and security risks.

As an example, just running emacs with the following packages:
- realgud
- ansible
- parrot
- alchemist

You get the following load-path:
```
(
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/alchemist-20180312.604"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/company-20181221.738"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/dash-20180910.1156"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/elixir-mode-20180711.545"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/epl-20180205.1249"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/f-20180106.122"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/load-relative-20170526.310"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/loc-changes-20160801.1008"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/parrot-20181026.912"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/pkg-info-20150517.443"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/s-20180406.108"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/test-simple-20170527.832"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/alchemist-20180312.604/alchemist-server" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/dict"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/parrot-20181026.912/img"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/alchemist-20180312.604/alchemist-server/lib"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/alchemist-20180312.604/alchemist-server/test"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/yaml-mode" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/parrot-20181026.912/img/confused" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/parrot-20181026.912/img/default"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/parrot-20181026.912/img/emacs"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/parrot-20181026.912/img/nyan"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/parrot-20181026.912/img/rotating" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/parrot-20181026.912/img/science"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/parrot-20181026.912/img/thumbsup"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/common"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/lang"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/alchemist-20180312.604/alchemist-server/lib/api"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/alchemist-20180312.604/alchemist-server/lib/helpers"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/alchemist-20180312.604/alchemist-server/lib/server"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/alchemist-20180312.604/alchemist-server/test/api"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/alchemist-20180312.604/alchemist-server/test/fixtures"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/alchemist-20180312.604/alchemist-server/test/helpers"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/alchemist-20180312.604/alchemist-server/test/server"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/common/buffer"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/bashdb"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/gdb" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/gub"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/ipdb"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/jdb"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/kshdb"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/nodejs" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/pdb"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/perldb"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/rdebug"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/remake" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/trepan"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/trepan.pl"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/trepan2"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/trepan3k"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/trepanjs"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/realgud-20181210.1125/realgud/debugger/zshdb"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/a10"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/amazon"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/azure"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/basics"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/citrix" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/commands"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/digital_ocean"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/docker" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/f5"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/files"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/google" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/helper" 
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/inventory"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/language"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/linode"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/logic"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/messaging"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/misc"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/monitoring"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/mysql"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/network"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/notification"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/openstack"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/os"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/postgresql"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/rackspace"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/source_control"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/system"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/vmware"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/web_infrastructure"
"/nix/store/481qlvqh4q259bsqi2zngk0fk290sv7n-emacs-packages-deps/share/emacs/site-lisp/elpa/ansible-20180812.1814/snippets/text-mode/ansible/windows"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/vc"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/url"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/textmodes"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/progmodes"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/play"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/org"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/nxml"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/net"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/mh-e"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/mail"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/leim" 
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/language"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/international"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/image" 
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/gnus" 
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/eshell"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/erc" 
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/emulation" 
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/emacs-lisp"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/cedet"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/calendar"
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/calc" 
"/nix/store/p1if8dbvw752c5n4qrxrnkyjz45q0sln-emacs-26.1/share/emacs/26.1/lisp/obsolete"
)
```

This packages are selected as a subset which I see in my own setup, with various different things.
- alchemist includes it's tests and all its subfolders, fixtures etc.
- parrot includes image folders
- realgud actually breaks as it includes directories with files named python, js e.t.c. which takes precedence over these modes shipped by Emacs.
- ansible includes all of it's snippet folders

This is just an example and there are probably much more cases if you take a look at your load-path.

I mentioned this in the closed issue #33412 but I think it is valid to highlight as it's own thing.

I am not entirely sure how to fix this, I tried to revert d17d18ad81c07af2646a631e9ed129c54871b7a7 and 7cfdb2b1b56f25c166feee2780d7b1b59eea8923 but neither seems to fix the issue. However I am not sure the revert of the former was successful as I still see the `subdirs.el` in my `max-emacs-packages-deps` output.

### Steps to reproduce
```
nix-shell -p '(pkgs.emacsPackagesNgGen pkgs.emacs26).emacsWithPackages(epkgs: (with epkgs.melpaPackages; [ realgud ansible parrot alchemist ]))' --run 'emacs -Q'
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.13, NixOS, 19.09.git.d82eec051c8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-18.09.2327.37694c8cc0e"`
 - channels(terje.larsen): `""`
 - nixpkgs: 128d96e3c35

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57622
