From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon session crash after lock or suspend with multi-monitors
Date: Mon, 06 May 2019 18:28:22 +0000
Message-ID: <60082.c489725013@nixpkgs.nixlore.dev>
In-Reply-To: <60082@nixpkgs.nixlore.dev>
References: <60082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60082#issuecomment-489725013
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried [Obtaining a stack and JS trace using GDB for an already running gnome-shell
](https://wiki.gnome.org/Community/GettingInTouch/Bugzilla/GettingTraces/Details#Obtaining_a_stack_and_JS_trace_using_GDB_for_an_already_running_gnome-shell)
```
sudo gdb -p $(pgrep -U $USER gnome-session) -batch   -ex "set logging on" -ex continue   -ex "bt full" -ex "call gjs_dumpstack()"   -ex quit
```
but i only got:
```
[davidak@ethmoid:~]$ cat gdb.txt 
The program is not being run.
No stack.
No symbol table is loaded.  Use the "file" command.
The program is not being run.
No stack.
No symbol table is loaded.  Use the "file" command.
The program is not being run.
No stack.
No symbol table is loaded.  Use the "file" command.
The program is not being run.
No stack.
No symbol table is loaded.  Use the "file" command.
[Inferior 1 (process 3422) detached]
Exception ignored in: <gdb.GdbOutputFile object at 0x7fb7aa883630>
Traceback (most recent call last):
  File "/nix/store/czlqn7qg45hxxmdy5s4sk22ggvb13pys-gdb-8.2.1/share/gdb/python/gdb/__init__.py", line 43, in flush
    def flush(self):
KeyboardInterrupt
```
(I locked the screen, tried to unlock but screen was dark no matter what i did. after hitting the power button the system shut down)
