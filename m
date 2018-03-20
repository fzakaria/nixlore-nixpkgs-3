From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cvs login on HighSierra gives Illegal instruction: 4
Date: Tue, 20 Mar 2018 05:29:55 +0000
Message-ID: <36532.c374480950@nixpkgs.nixlore.dev>
In-Reply-To: <36532@nixpkgs.nixlore.dev>
References: <36532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36532#issuecomment-374480950
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running in `lldb` gives me this:
```
➜  ANGLE lldb ~/nixpkgs/result/bin/bison src/compiler/preprocessor/ExpressionParser.y
(lldb) target create "/Users/badi/nixpkgs/result/bin/bison"
Current executable set to '/Users/badi/nixpkgs/result/bin/bison' (x86_64).
(lldb) settings set -- target.run-args  "src/compiler/preprocessor/ExpressionParser.y"
(lldb) run
Process 44750 launched: '/Users/badi/nixpkgs/result/bin/bison' (x86_64)
Process 44750 stopped
* thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_INSTRUCTION (code=EXC_I386_INVOP, subcode=0x0)
    frame #0: 0x00007fff7caa6a0b libsystem_c.dylib`__vfprintf + 16437
libsystem_c.dylib`__vfprintf:
->  0x7fff7caa6a0b <+16437>: ud2
    0x7fff7caa6a0d <+16439>: nopl   (%rax)
    0x7fff7caa6a10 <+16442>: retq
```
Something odd with libsystem maybe?
