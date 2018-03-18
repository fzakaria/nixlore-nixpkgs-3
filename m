From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Sun, 18 Mar 2018 23:38:52 +0000
Message-ID: <37316.c374067200@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-374067200
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj
Thanks for doing this.

I tried to run
```
/nix/store/h7x5r5rsciscgwp86lnjyh3cyg77h42g-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py install en-US
```
but I got:
```
Installing en-US: English (United States)
/nix/store/cv836804w0lcbmpan1aljzlzq6v3f66z-qtbase-5.10.1/qtwebengine_dictionaries does not exist, creating the directory
Traceback (most recent call last):
  File "/nix/store/h7x5r5rsciscgwp86lnjyh3cyg77h42g-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py", line 281, in <module>
    main()
  File "/nix/store/h7x5r5rsciscgwp86lnjyh3cyg77h42g-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py", line 275, in main
    install(filter_languages(languages, args.language))
  File "/nix/store/h7x5r5rsciscgwp86lnjyh3cyg77h42g-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py", line 232, in install
    install_lang(lang)
  File "/nix/store/h7x5r5rsciscgwp86lnjyh3cyg77h42g-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py", line 220, in install_lang
    os.makedirs(spell.dictionary_dir())
  File "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/lib/python3.6/os.py", line 220, in makedirs
    mkdir(name, mode)
OSError: [Errno 30] Read-only file system: '/nix/store/cv836804w0lcbmpan1aljzlzq6v3f66z-qtbase-5.10.1/qtwebengine_dictionaries'
```
Did I run it correctly?
I manually copy-pasted your patch, and might have messed that up.
