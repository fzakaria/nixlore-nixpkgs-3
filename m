From: "odygrd" <odygrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-log: init at 10.1.0
Date: Fri, 18 Dec 2026 19:16:31 +0000
Message-ID: <602827.c7850818459@nixpkgs.nixlore.dev>
In-Reply-To: <602827@nixpkgs.nixlore.dev>
References: <602827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602827#issuecomment-7850818459
X-GitHub-Login: odygrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrew-field Thanks for catching this! Your substitutions matched my patch. I missed the case where the only formatting argument is a `const char*`, like `ex.what()`. With `{f, l}`, the compiler also considered the tagged overload.

I've updated https://github.com/iw4x/launcher/pull/84. Keep your clock change and replace the entire original `quill::log` call with this line, keeping the trailing backslash in the macro.
```cpp
quill::log<quill::Logger, A...> (q, L, f, static_cast<A&&> (a)..., l);
```
I reproduced the error and verified the fix with `ex.what()` on both Quill 14.0.0 and 14.1.0. The PR also adjusts the missing-helper test for the colour reset before the newline. [Full build2 CI](https://ci.stage.build2.org/@ead31299-a967-4059-b193-a07b0805f09b) is pending.
