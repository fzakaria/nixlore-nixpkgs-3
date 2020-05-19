From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird U2F support doesn't work
Date: Tue, 19 May 2020 01:52:53 +0000
Message-ID: <87642.c630528526@nixpkgs.nixlore.dev>
In-Reply-To: <87642@nixpkgs.nixlore.dev>
References: <87642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87642#issuecomment-630528526
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am logging my progress on this to motivate myself, and in case anybody else chooses to work on it. I don't know when or whether I'll have time to finish.

I wanted to verify my hypothesis that libudev isn't being found at runtime. I made the following change to the Thunderbird source:

```
diff --git a/src/dom/webauthn/libudev-sys/src/lib.rs b/src/dom/webauthn/libudev-sys/src/lib.rs
index c422399d85..3999a95505 100644
--- a/src/dom/webauthn/libudev-sys/src/lib.rs
+++ b/src/dom/webauthn/libudev-sys/src/lib.rs
@@ -56,9 +56,17 @@ impl Library {
     let name = CString::new(name).unwrap();
     let name = name.as_ptr();
 
-    Library(unsafe {
+    let result = Library(unsafe {
       ifnull!(dlopen(name, flags_noload), dlopen(name, flags))
-    })
+    });
+
+    match result {
+        Library(pointer) => {
+            println!("IAK libudev.so.1 {:?}", pointer)
+        }
+    };
+
+    result
   }
 
   fn get(&self, name: &'static str) -> *mut c_void {

```

When I ran it, this printed out the following output:

```
IAK libudev.so.1 0x0
```

That's a void pointer. So I'm now reasonably confident that this dlopen() failure is the problem. I think simply putting `libudev` in the `buildInputs` isn't sufficient for the Thunderbird build system to find it. I'll try my best to understand the build system and figure out what else is needed.
