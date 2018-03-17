From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuck: fix darwin build
Date: Sat, 17 Mar 2018 13:37:46 +0000
Message-ID: <37246.c373920709@nixpkgs.nixlore.dev>
In-Reply-To: <37246@nixpkgs.nixlore.dev>
References: <37246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37246#issuecomment-373920709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37246&attempt_id=f06f4f19-fd39-4511-a915-99a2a89ffe48)

Attempted: chuck

Partial log (click to expand)
```
clang -I. -Ilo -O3 -D__MACOSX_CORE__  -isysroot /Developer/SDKs/MacOSX10.4u.sdk -DHAVE_CONFIG_H -I.  -c lo/server_thread.c -o lo/server_thread.o
clang -I. -Ilo -O3 -D__MACOSX_CORE__  -isysroot /Developer/SDKs/MacOSX10.4u.sdk -DHAVE_CONFIG_H -I.  -c lo/timetag.c -o lo/timetag.o
clang++ -o chuck util_sndfile.o chuck.tab.o chuck.yy.o util_math.o util_network.o util_raw.o util_xforms.o chuck_absyn.o chuck_parse.o chuck_errmsg.o chuck_frame.o chuck_symbol.o chuck_table.o chuck_utils.o chuck_vm.o chuck_instr.o chuck_scan.o chuck_type.o chuck_emit.o chuck_compile.o chuck_dl.o chuck_oo.o chuck_lang.o chuck_ugen.o chuck_main.o chuck_otf.o chuck_stats.o chuck_bbq.o chuck_shell.o chuck_console.o chuck_globals.o chuck_io.o digiio_rtaudio.o hidio_sdl.o midiio_rtmidi.o RtAudio/RtAudio.o rtmidi.o ugen_osc.o ugen_filter.o ugen_stk.o ugen_xxx.o ulib_machine.o ulib_math.o ulib_std.o ulib_opsc.o ulib_regex.o util_buffers.o util_console.o util_string.o util_thread.o util_opsc.o util_serial.o util_hid.o uana_xform.o uana_extract.o lo/address.o lo/blob.o lo/bundle.o lo/message.o lo/method.o lo/pattern_match.o lo/send.o lo/server.o lo/server_thread.o lo/timetag.o  -isysroot /Developer/SDKs/MacOSX10.4u.sdk -framework CoreAudio -framework CoreMIDI -framework CoreFoundation -framework IOKit -framework Carbon -framework AppKit -framework Foundation  -lstdc++ -lm
make: Leaving directory '/private/tmp/nix-build-chuck-1.3.5.2.drv-0/chuck-1.3.5.2/src'
installing
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jallllks7dp1d6mjbligd900lj0126w-chuck-1.3.5.2/bin
patching script interpreter paths in /nix/store/3jallllks7dp1d6mjbligd900lj0126w-chuck-1.3.5.2
/nix/store/3jallllks7dp1d6mjbligd900lj0126w-chuck-1.3.5.2
```
