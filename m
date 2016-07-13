From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix Spidermonkey builds (on ARM)
Date: Wed, 13 Jul 2016 12:24:09 +0000
Message-ID: <16850.c232339143@nixpkgs.nixlore.dev>
In-Reply-To: <16850@nixpkgs.nixlore.dev>
References: <16850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16850#issuecomment-232339143
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is a weird problem that started to occur since the GCC 5.4 bump. As far as I can tell we get an unalignment trap from a vector instruction where 8-byte alignment is required but the address is only 4-byte aligned:
```
   0x21e4f0 <js::mjit::Compiler::finishThisUp()+5272>:  cmp r1, r8
   0x21e4f4 <js::mjit::Compiler::finishThisUp()+5276>:  bls 0x21e5fc <js::mjit::Compiler::finishThisUp()+5540>
   0x21e4f8 <js::mjit::Compiler::finishThisUp()+5280>:  cmp r3, #0
   0x21e4fc <js::mjit::Compiler::finishThisUp()+5284>:  beq 0x21e51c <js::mjit::Compiler::finishThisUp()+5316>
=> 0x21e500 <js::mjit::Compiler::finishThisUp()+5288>:  vst1.8  {d16-d17}, [r3 :64]
   0x21e504 <js::mjit::Compiler::finishThisUp()+5292>:  vstr    d16, [r3, #16]
   0x21e508 <js::mjit::Compiler::finishThisUp()+5296>:  vstr    d16, [r3, #24]
   0x21e50c <js::mjit::Compiler::finishThisUp()+5300>:  vstr    d16, [r3, #32]
   0x21e510 <js::mjit::Compiler::finishThisUp()+5304>:  vstr    d16, [r3, #40]  ; 0x28
   0x21e514 <js::mjit::Compiler::finishThisUp()+5308>:  vstr    d16, [r3, #48]  ; 0x30
   0x21e518 <js::mjit::Compiler::finishThisUp()+5312>:  vstr    d16, [r3, #56]  ; 0x38
   0x21e51c <js::mjit::Compiler::finishThisUp()+5316>:  ldr lr, [r2]

(gdb) p/x $r3
$5 = 0x3963fc

(gdb)  bt
#0  0x0021e500 in js::mjit::Compiler::finishThisUp (this=<optimized out>) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/methodjit/Compiler.cpp:1672
#1  0x0023d99c in js::mjit::Compiler::performCompilation (this=this@entry=0xbeff8e78) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/methodjit/Compiler.cpp:545
#2  0x0023db0c in js::mjit::Compiler::compile (this=this@entry=0xbeff8e78) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/methodjit/Compiler.cpp:116
#3  0x0023de60 in js::mjit::CanMethodJIT (cx=0x387708, script=0xb520d4a0, pc=0x0, construct=<optimized out>, request=js::mjit::CompileRequest_Interpreter, frame=0xb5e000a8) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/methodjit/Compiler.cpp:1020
#4  0x000a213c in js::Interpret (cx=0x387708, entryFrame=0x188, entryFrame@entry=0xb5e00020, interpMode=(unknown: 3204428056), interpMode@entry=js::JSINTERP_NORMAL) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/jsinterp.cpp:1465
#5  0x000a2d54 in js::RunScript (cx=cx@entry=0x387708, script=<optimized out>, fp=<optimized out>) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/jsinterp.cpp:309
#6  0x000a3fe8 in js::ExecuteKernel (result=0x0, evalInFrame=0x0, type=js::EXECUTE_GLOBAL, thisv=..., scopeChain=..., script=..., cx=0x387708) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/jsinterp.cpp:494
#7  js::Execute (cx=cx@entry=0x387708, script=script@entry=..., scopeChainArg=..., rval=rval@entry=0x0) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/jsinterp.cpp:532
#8  0x00025138 in JS_ExecuteScript (cx=cx@entry=0x387708, objArg=0xb5209040, objArg@entry=0x0, scriptArg=scriptArg@entry=0xb520d438, rval=0x0) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/jsapi.cpp:5633
#9  0x00018f84 in Process (cx=cx@entry=0x387708, obj_=0x0, obj_@entry=0xb5209040, filename=<optimized out>, forceTTY=forceTTY@entry=false) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/shell/js.cpp:433
#10 0x0001c208 in ProcessArgs (op=0xbeffdc98, obj_=0xb5209040, cx=0x387708) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/shell/js.cpp:4795
#11 Shell (cx=cx@entry=0x387708, op=op@entry=0xbeffdc98, envp=<optimized out>) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/shell/js.cpp:4847
#12 0x00013cd8 in main (argc=<optimized out>, argv=<optimized out>, envp=<optimized out>) at /tmp/nix-build-spidermonkey-17.0.0.drv-0/mozjs17.0.0/js/src/shell/js.cpp:5022
```
and the code is:
```
    ic::GetElementIC *jitGetElems = (ic::GetElementIC *)cursor;
    chunk->nGetElems = getElemICs.length();
    cursor += sizeof(ic::GetElementIC) * chunk->nGetElems;
    for (size_t i = 0; i < chunk->nGetElems; i++) {
        ic::GetElementIC &to = jitGetElems[i];
        GetElementICInfo &from = getElemICs[i];

        new (&to) ic::GetElementIC();                          // <--------- this line
        from.copyTo(to, fullCode, stubCode);

        to.typeReg = from.typeReg;
        to.objReg = from.objReg;
        to.idRemat = from.id;
```
It's pretty weird to see vector instructions there, but I guess that's an inlined vector-optimized memset. So either those pointer-casting tricks are operating on not-enough aligned memory or GCC 5.4 is buggy.

One thing that might fix this (maybe by accident) would be to change the FPU flags used by GCC. I'm planning to do this anyway since somebody told me the current FPU flags don't work on Scaleway. So I'll try that first.
