From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plugin "fancy" in Claws Mail is not working
Date: Fri, 16 Oct 2015 18:05:11 +0000
Message-ID: <10421.c148787531@nixpkgs.nixlore.dev>
In-Reply-To: <10421@nixpkgs.nixlore.dev>
References: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421#issuecomment-148787531
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~ ❯ nixos-version
15.09.597.71e29b4 (Dingo)
~ ❯ sudo nix-channel --list 
nixos https://nixos.org/channels/nixos-15.09
~ ❯ ls -l $(which claws-mail)
lrwxrwxrwx 1 root nixbld 76 Jan  1  1970 /run/current-system/sw/bin/claws-mail -> /nix/store/0dlf3wh0g3lqmkavvarybyx8nfdsprdv-claws-mail-3.11.1/bin/claws-mail*
~ ❯ nix-store -qR $(which claws-mail) | grep webkit
/nix/store/j0mdz0f23f0m7ni8jwxf72p0f87hzam0-webkitgtk-2.4.9
~ ❯ grep -C3 plugin ~/.claws-mail/clawsrc
display_header=1
display_xface=1
render_html=1
invoke_plugin_on_html=1
promote_html_part=0
line_space=2
never_send_retrcpt=0
--
addressbookeditpersonwin_height=320
addressbookeditgroupwin_width=580
addressbookeditgroupwin_height=340
pluginswin_width=423
pluginswin_height=300
prefswin_width=700
prefswin_height=550
folderitemwin_width=500
--
[Plugins_Common]

[Plugins_GTK2]
/nix/store/wyspdbyhimbkyk9jwhycvsri3v08im1r-claws-mail-3.11.1/lib/claws-mail/plugins/notification.so
/nix/store/0dlf3wh0g3lqmkavvarybyx8nfdsprdv-claws-mail-3.11.1/lib/claws-mail/plugins/fancy.so

[NotificationPlugin]
include_mail=1
--
enable_images=1
enable_remote_content=1
enable_scripts=0
enable_plugins=0
open_external=1
zoom_level=100
enable_java=0
~ ❯ cat ~/.claws-mail/clawsrc | perl -ne 'if (/^\[/) {$p = !!/\[fancy]/i;} if ($p) {print}'
[fancy]
enable_images=1
enable_remote_content=1
enable_scripts=0
enable_plugins=0
open_external=1
zoom_level=100
enable_java=0
enable_proxy=0
proxy_server=http://SERVERNAME:PORT
stylesheet=

```
