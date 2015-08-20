From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Nightly 40.0.2 segmentation errors
Date: Thu, 20 Aug 2015 14:01:48 +0000
Message-ID: <9368.c133019180@nixpkgs.nixlore.dev>
In-Reply-To: <9368@nixpkgs.nixlore.dev>
References: <9368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9368#issuecomment-133019180
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The segmentation fault happens when I switch windows or tabs.
Same additional information:
- I usually have many tabs opened
- I use Youtube alot
- I do not use flash

Here some log information:

```
[1] markus@y510p> firefox                                                                                                                                                                                                                                                                                                   ~

(process:6010): GLib-CRITICAL **: g_slice_set_config: assertion 'sys_page_size == 0' failed
2015-08-20 16:04:06: stackwalker.cc:125: INFO: Couldn't load symbols for: /nix/store/jlygv8k720s252qf9c0hdd2riai4a900-firefox-40.0.2/lib/firefox-40.0.2/libxul.so|4203A2CC476A7C870E652E808737C99C0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c400b5ba0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c400aed60
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x226
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370518
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370680
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370620
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370580
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x22c
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x22d
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x22e
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370570
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb37055f
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370640
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x233
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x234
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x235
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca4278
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370630
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c549a2c40
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x239
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x23a
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x23b
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x23c
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x23d
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x23e
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x23f
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c41235800
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca4260
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370670
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370630
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca42c0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370cd0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370d70
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca42b0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x1eb371040
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c5d9eace0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c6406546f
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca4280
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370da0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79b66f10
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca4278
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370d40
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79b66f10
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x90
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x4
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x6600000618
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca42c0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370d80
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c400aed60
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c7993b6e0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca42b0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370dc0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c400b9c18
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca4260
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca4278
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x1
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c7993b6e0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb3707d0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c53fad9e0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370e80
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca42b0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370cc0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb371030
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca4298
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370ec0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370e80
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370c40
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370d80
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370c20
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370ce0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca42c8
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c7993b6e0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca42c0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370d60
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370c60
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370d40
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370dc0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca4280
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb3707d0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370e90
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca42f0
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca4260
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79975248
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79ca4260
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb3707d8
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x2
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7f5c79b82660
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0xffffffff00000000
2015-08-20 16:04:06: basic_code_modules.cc:88: INFO: No module at 0x7fffeb370700

(firefox:6010): Gdk-CRITICAL **: IA__gdk_window_get_events: assertion 'GDK_IS_WINDOW (window)' failed

(firefox:6010): GLib-GObject-CRITICAL **: g_object_ref: assertion 'G_IS_OBJECT (object)' failed

(firefox:6010): GLib-GObject-CRITICAL **: g_object_unref: assertion 'G_IS_OBJECT (object)' failed

(firefox:6010): Gdk-CRITICAL **: IA__gdk_window_get_events: assertion 'GDK_IS_WINDOW (window)' failed

(firefox:6010): GLib-GObject-CRITICAL **: g_object_ref: assertion 'G_IS_OBJECT (object)' failed

(firefox:6010): GLib-GObject-CRITICAL **: g_object_unref: assertion 'G_IS_OBJECT (object)' failed

(firefox:6010): Gtk-WARNING **: Das Symbol »folder« konnte nicht gefunden werden,
ebenso wenig wie das Thema »hicolor«. Möglicherweise müssen Sie es installieren.
Sie können sich eine Kopie herunterladen unter:
    http://icon-theme.freedesktop.org/releases
console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11

console.error: downloadhelper: 
Object
  - prototype Object
console.error: downloadhelper: 
  Message: TypeError: can't access dead object
  Stack:
    CheckSize@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://b9db16a4-6edc-47ec-a1f4-b86292ed211d/downloadhelper/data/commonPanel.js:27:11
onFire@resource://gre/modules/commonjs/toolkit/loader.js -> resource://gre/modules/commonjs/sdk/loader/sandbox.js -> resource://gre/modules/commonjs/sdk/content/content-worker.js:149:11
(firefox:6010): Gdk-CRITICAL **: IA__gdk_window_get_events: assertion 'GDK_IS_WINDOW (window)' failed

(firefox:6010): GLib-GObject-CRITICAL **: g_object_ref: assertion 'G_IS_OBJECT (object)' failed

(firefox:6010): GLib-GObject-CRITICAL **: g_object_unref: assertion 'G_IS_OBJECT (object)' failed


```
