From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add dfhack
Date: Thu, 05 Nov 2015 23:39:55 +0000
Message-ID: <10800.c154233222@nixpkgs.nixlore.dev>
In-Reply-To: <10800@nixpkgs.nixlore.dev>
References: <10800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10800#issuecomment-154233222
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After building it with `nix-build . -A dwarf_fortress` (_without_ DFHack) I get the following error on start:

```
% ./result/bin/dwarf-fortress
+ data_dir=/home/moritz/.local/share/df_linux
+ pkg_dir=/nix/store/1sk2pazh3plwrv70758d6g7nd7armmrq-dwarf-fortress-0.40.24/share/df_linux
+ . /nix/store/1sk2pazh3plwrv70758d6g7nd7armmrq-dwarf-fortress-0.40.24/share/df_linux/shell/install-df-data-to-home.sh
+++ readlink /home/moritz/.local/share/df_linux/raw
++ [[ '' != \/\n\i\x\/\s\t\o\r\e\/\1\s\k\2\p\a\z\h\3\p\l\w\r\v\7\0\7\5\8\d\6\g\7\n\d\7\a\r\m\m\r\q\-\d\w\a\r\f\-\f\o\r\t\r\e\s\s\-\0\.\4\0\.\2\4\/\s\h\a\r\e\/\d\f\_\l\i\n\u\x\/\r\a\w ]]
++ rm -f /home/moritz/.local/share/df_linux/raw
++ ln -s /nix/store/1sk2pazh3plwrv70758d6g7nd7armmrq-dwarf-fortress-0.40.24/share/df_linux/raw /home/moritz/.local/share/df_linux/raw
ln: failed to create symbolic link ‘/home/moritz/.local/share/df_linux/raw’: No such file or directory

```
