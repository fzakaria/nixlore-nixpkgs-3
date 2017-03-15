From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=C2=ABNightly_52.0=C2=BB_as_provided_by_the_`firefox`_packa?= =?utf-8?q?ge_crashes_on_master?=
Date: Wed, 15 Mar 2017 03:06:15 +0000
Message-ID: <23857.c286627890@nixpkgs.nixlore.dev>
In-Reply-To: <23857@nixpkgs.nixlore.dev>
References: <23857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23857#issuecomment-286627890
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

call stack
```
#0  0x00007ffff26197c2 in js::intl_availableCollations(JSContext*, unsigned int, JS::Value*) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#1  0x00007ffff2c0d2b1 in js::CallJSNative(JSContext*, bool (*)(JSContext*, unsigned int, JS::Value*), JS::CallArgs const&) () from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#2  0x00007ffff2c013b3 in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#3  0x00007ffff2bf3fd6 in Interpret(JSContext*, js::RunState&) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#4  0x00007ffff2c01155 in js::RunScript(JSContext*, js::RunState&) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#5  0x00007ffff2c014b5 in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#6  0x00007ffff2bf3fd6 in Interpret(JSContext*, js::RunState&) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#7  0x00007ffff2c01155 in js::RunScript(JSContext*, js::RunState&) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#8  0x00007ffff2c014b5 in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#9  0x00007ffff2bf3fd6 in Interpret(JSContext*, js::RunState&) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#10 0x00007ffff2c01155 in js::RunScript(JSContext*, js::RunState&) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#11 0x00007ffff2c014b5 in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#12 0x00007ffff2bf3fd6 in Interpret(JSContext*, js::RunState&) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#13 0x00007ffff2c01155 in js::RunScript(JSContext*, js::RunState&) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#14 0x00007ffff2c014b5 in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#15 0x00007ffff2c018ce in js::Call(JSContext*, JS::Handle<JS::Value>, JS::Handle<JS::Value>, js::AnyInvokeArgs const&, JS::MutableHandle<JS::Value>) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#16 0x00007ffff2618491 in GetInternals(JSContext*, JS::Handle<JSObject*>) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#17 0x00007ffff26217fa in NewUCollator(JSContext*, JS::Handle<JSObject*>) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#18 0x00007ffff262fd57 in js::intl_CompareStrings(JSContext*, unsigned int, JS::Value*) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#19 0x00007ffff2c0d2b1 in js::CallJSNative(JSContext*, bool (*)(JSContext*, unsigned int, JS::Value*), JS::CallArgs const&) () from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#20 0x00007ffff2c013b3 in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#21 0x00007ffff2bf3fd6 in Interpret(JSContext*, js::RunState&) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#22 0x00007ffff2c01155 in js::RunScript(JSContext*, js::RunState&) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#23 0x00007ffff2c014b5 in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#24 0x00007ffff2bf3fd6 in Interpret(JSContext*, js::RunState&) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#25 0x00007ffff2c01155 in js::RunScript(JSContext*, js::RunState&) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#26 0x00007ffff2c014b5 in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
#27 0x00007ffff2f4667a in js::jit::DoCallFallback(JSContext*, js::jit::BaselineFrame*, js::jit::ICCall_Fallback*, unsigned int, JS::Value*, JS::MutableHandle<JS::Value>) ()
   from /nix/store/nn89sbayirqbp6sjg3dxq4g0vcpywlaq-firefox-unwrapped-52.0/lib/firefox-52.0/libxul.so
```
