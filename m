From: "alex-giusi-tiri" <alex-giusi-tiri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Fri, 01 Mar 2019 16:08:24 +0000
Message-ID: <54278.c468716801@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-468716801
X-GitHub-Login: alex-giusi-tiri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what I am experiencing could be related to this bug (because of the reference to libgtk-3.so.0.2404.0 in journalctl):

Since I updated to the 19.03 channel, this happens. However, I have now rolled back to 18.09.

All open MATE terminals crash when one tab or a window is closed (via the GUI X button) and if the option Menu > Edit > Profiles > Default > Edit > Title and Command > When command exists == "Hold the terminal open".
If that option's value is kept to "Hold the terminal open", and if `exit` is executed before the tab is closed on a window having multiple tabs open, or if `exit` is executed on all tabs of a window, and the window is closed, then not any crash happens.
If that option has any other value, then not any crash happens, regardless of how the terminal is closed.

I have attached straces of multiple cases of workflow for comparison, and some journalctl entries.
[mate-terminal-when_exit_termin-on_close_tab_button+close_win_button-strace.log](https://github.com/NixOS/nixpkgs/files/2920106/mate-terminal-when_exit_termin-on_close_tab_button%2Bclose_win_button-strace.log)
[mate-terminal-when_exit_termin-on_exit_cmds-strace.log](https://github.com/NixOS/nixpkgs/files/2920107/mate-terminal-when_exit_termin-on_exit_cmds-strace.log)
[mate-terminal-when_hold_termin_open-on_close_tab_button-strace.log](https://github.com/NixOS/nixpkgs/files/2920108/mate-terminal-when_hold_termin_open-on_close_tab_button-strace.log)
[mate-terminal-when_hold_termin_open-on_close_window_button-strace.log](https://github.com/NixOS/nixpkgs/files/2920109/mate-terminal-when_hold_termin_open-on_close_window_button-strace.log)
[mate-terminal-when_hold_termin_open-on_exit_cmd+close_tab_button+close_window_button-strace.log](https://github.com/NixOS/nixpkgs/files/2920110/mate-terminal-when_hold_termin_open-on_exit_cmd%2Bclose_tab_button%2Bclose_window_button-strace.log)
[mate-terminal-when_hold_termin_open-on_exit_cmds+close_tab_button+close_window_button-strace.log](https://github.com/NixOS/nixpkgs/files/2920111/mate-terminal-when_hold_termin_open-on_exit_cmds%2Bclose_tab_button%2Bclose_window_button-strace.log)
[mate-terminal-when_restart_cmd-on_close_tab_button+close_win_button-strace.log](https://github.com/NixOS/nixpkgs/files/2920112/mate-terminal-when_restart_cmd-on_close_tab_button%2Bclose_win_button-strace.log)
[mate-terminal-when_restart_cmd-on_exit_cmd+close_win_button-strace.log](https://github.com/NixOS/nixpkgs/files/2920113/mate-terminal-when_restart_cmd-on_exit_cmd%2Bclose_win_button-strace.log)
[mate-terminal-crash-journalctl.log](https://github.com/NixOS/nixpkgs/files/2920105/mate-terminal-crash-journalctl.log)
[os-release.txt](https://github.com/NixOS/nixpkgs/files/2920124/os-release.txt)
