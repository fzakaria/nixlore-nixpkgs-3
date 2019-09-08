From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: init at 0.2.0
Date: Sun, 08 Sep 2019 04:16:02 +0000
Message-ID: <68279.c529168115@nixpkgs.nixlore.dev>
In-Reply-To: <68279@nixpkgs.nixlore.dev>
References: <68279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68279#issuecomment-529168115
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the feedback, I've pusehd the recommandation.
Seems like it fails on
```
   Compiling prettyprint v0.7.0
   Compiling nu v0.2.0 (/build/source)
error[E0133]: call to unsafe function is unsafe and requires unsafe function or block
  --> src/object/types.rs:17:20
   |
17 |         let name = std::intrinsics::type_name::<T>();
   |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ call to unsafe function
   |
   = note: consult the function's documentation for information on how to avoid undefined behavior

error[E0133]: call to unsafe function is unsafe and requires unsafe function or block
  --> src/object/types.rs:35:20
   |
35 |         let name = std::intrinsics::type_name::<T>();
   |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ call to unsafe function
   |
   = note: consult the function's documentation for information on how to avoid undefined behavior

error[E0133]: call to unsafe function is unsafe and requires unsafe function or block
  --> src/object/types.rs:72:22
   |
72 |         let t_name = std::intrinsics::type_name::<T>();
   |                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ call to unsafe function
   |
   = note: consult the function's documentation for information on how to avoid undefined behavior

error[E0133]: call to unsafe function is unsafe and requires unsafe function or block
  --> src/object/types.rs:73:22
   |
73 |         let u_name = std::intrinsics::type_name::<U>();
   |                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ call to unsafe function
   |
   = note: consult the function's documentation for information on how to avoid undefined behavior

error[E0133]: call to unsafe function is unsafe and requires unsafe function or block
   --> src/object/types.rs:101:20
    |
101 |         let name = std::intrinsics::type_name::<T>();
    |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ call to unsafe function
    |
    = note: consult the function's documentation for information on how to avoid undefined behavior

error[E0133]: call to unsafe function is unsafe and requires unsafe function or block
   --> src/object/types.rs:126:20
    |
126 |         let name = std::intrinsics::type_name::<T>();
    |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ call to unsafe function
    |
    = note: consult the function's documentation for information on how to avoid undefined behavior

error[E0133]: call to unsafe function is unsafe and requires unsafe function or block
  --> src/parser/deserializer.rs:73:20
   |
73 |         let name = std::intrinsics::type_name::<V::Value>();
   |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ call to unsafe function
   |
   = note: consult the function's documentation for information on how to avoid undefined behavior

error[E0133]: call to unsafe function is unsafe and requires unsafe function or block
   --> src/parser/deserializer.rs:240:24
    |
240 |             let name = std::intrinsics::type_name::<V::Value>();
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ call to unsafe function
    |
    = note: consult the function's documentation for information on how to avoid undefined behavior

error: aborting due to 8 previous errors

For more information about this error, try `rustc --explain E0133`.
error: Could not compile `nu`.

```
so it does seem I should try master as @evanjs did. Compiling this took way too long, is there some work to install rust dependencies as derivations ? compiling from scratch everytime takes a toll on the machine and my mind. If master doesn't compile, maybe it's just easier to wait a bit for the ecosystem to catch up.
