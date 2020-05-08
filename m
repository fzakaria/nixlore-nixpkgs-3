From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `vterm` crashes Emacs if compiled with `imagemagick = unstable.imagemagickBig`
Date: Fri, 08 May 2020 05:02:15 +0000
Message-ID: <66295.c625631613@nixpkgs.nixlore.dev>
In-Reply-To: <66295@nixpkgs.nixlore.dev>
References: <66295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66295#issuecomment-625631613
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this, too. I don't have time to debug it, but `gdb` is indeed suggesting something bad happening in Ghostscript.

```
Thread 1 ".emacs-28.0.50-" received signal SIGSEGV, Segmentation fault.
0x00007f088238fc5b in codepoint_to_utf8 ()
   from /nix/store/gaxsyaalmnj1il2j24grvg8kr24fi0sg-ghostscript-9.50/lib/libgs.so.9
(gdb) bt
#0  0x00007f088238fc5b in codepoint_to_utf8 ()
   from /nix/store/gaxsyaalmnj1il2j24grvg8kr24fi0sg-ghostscript-9.50/lib/libgs.so.9
#1  0x00007f0871df8d79 in refresh_lines ()
   from /nix/store/2byhxklvci4wfcpfalp6x324xhg0wg2b-emacs-packages-deps/share/emacs/site-lisp/elpa/vterm-20200418.1610/vterm-module.so                                                                            
#2  0x00007f0871df959e in term_redraw ()
   from /nix/store/2byhxklvci4wfcpfalp6x324xhg0wg2b-emacs-packages-deps/share/emacs/site-lisp/elpa/vterm-20200418.1610/vterm-module.so                                                                            
#3  0x00007f0871df95d8 in Fvterm_redraw ()
   from /nix/store/2byhxklvci4wfcpfalp6x324xhg0wg2b-emacs-packages-deps/share/emacs/site-lisp/elpa/vterm-20200418.1610/vterm-module.so                                                                            
#4  0x00000000005b3cce in funcall_module ()
#5  0x0000000000587407 in Ffuncall ()
#6  0x00000000005c3438 in exec_byte_code ()
#7  0x0000000000587407 in Ffuncall ()
#8  0x00000000005878b2 in Fapply ()
#9  0x00000000005874b3 in Ffuncall ()
#10 0x00000000005c3438 in exec_byte_code ()
#11 0x0000000000587407 in Ffuncall ()
#12 0x000000000058756a in call1 ()
#13 0x00000000005103e6 in timer_check ()
#14 0x00000000005106c5 in readable_events ()
#15 0x00000000005148d7 in get_input_pending ()
#16 0x0000000000514a4f in detect_input_pending_run_timers ()
#17 0x00000000005ce474 in wait_reading_process_output ()
#18 0x0000000000433626 in sit_for ()
#19 0x000000000051841b in read_char ()
#20 0x000000000051894e in read_key_sequence ()
#21 0x000000000051a399 in command_loop_1 ()
#22 0x000000000058679f in internal_condition_case ()
#23 0x000000000050b048 in command_loop_2 ()
#24 0x0000000000586703 in internal_catch ()
#25 0x000000000050afd6 in command_loop ()
#26 0x000000000050e30f in recursive_edit_1 ()
#27 0x000000000050e62d in Frecursive_edit ()
#28 0x0000000000429b6b in main ()
```
