From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: all distrho plugins segfault Ardour and jalv
Date: Fri, 16 Jun 2017 11:44:46 +0000
Message-ID: <26623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26623
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I get the following output as soon as I insert a distrho-ports plugin in ardour:

```
Skip explicit buffer seconds, preset in use
UI::flush_pending timed out after 10s.
The program 'ardour-5.6.08353095' received an X Window System error.
This probably reflects a bug in the program.
The error was 'BadShmSeg (invalid shared segment parameter)'.
  (Details: serial 48 error_code 128 request_code 130 minor_code 2)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the --sync command line
   option to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
[1]    28770 segmentation fault  ardour5 --sync /tmp/ArdourTest/ArdourTest.ardour
```

`jalv.gtk --sync urn:juced:DrumSynth` gives me:

```
The program 'jalv.gtk' received an X Window System error.
This probably reflects a bug in the program.
The error was 'BadShmSeg (invalid shared segment parameter)'.
  (Details: serial 53 error_code 128 request_code 130 minor_code 2)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the --sync command line
   option to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
```

I also tried with the latest git of distrho; same issue.
I don't know if this is a NixOS issue, or an upstream issue, see:
https://github.com/DISTRHO/DISTRHO-Ports/issues/17

## Technical details

Below is my current info, but this was also an issue with earlier versions of NixOS.

* System: 17.03.git.62a2890 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1264.9ed5dbafe3"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26623
