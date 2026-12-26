From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-mcp-server: init at 2.10.0
Date: Sat, 26 Dec 2026 17:36:52 +0000
Message-ID: <605735.c8099169447@nixpkgs.nixlore.dev>
In-Reply-To: <605735@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735#issuecomment-8099169447
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A MuPDF failure (not related to this PR) is causing these failures on Linux platforms:
```
┃        > Traceback (most recent call last):
┃        >     scripts/mupdfwrap.py:6:<module>(): wrap.__main__.main()
┃        >     scripts/wrap/__main__.py:3143:main(): jlib.exception_info()
┃        >     ^except raise:
┃        >     scripts/wrap/__main__.py:3141:main(): main2()
┃        >     scripts/wrap/__main__.py:2499:main2(): build( build_dirs, swig_command, args, vs_upgrade, make_command)
┃        >     scripts/wrap/__main__.py:1636:build(): build_0(
┃        >     scripts/wrap/__main__.py:1312:build_0(): cpp.cpp_source(
┃        >     scripts/wrap/cpp.py:5796:cpp_source(): make_function_wrappers(
┃        >     scripts/wrap/cpp.py:2369:make_function_wrappers(): function_wrapper_class_aware(
┃        >     scripts/wrap/cpp.py:3625:function_wrapper_class_aware(): function_wrapper_class_aware_body(
┃        >     scripts/wrap/cpp.py:3162:function_wrapper_class_aware_body(): if wrap_return in ('pointer', 'const pointer') and parse.has_refs( tu, return_cursor.type):
┃        >     scripts/wrap/parse.py:341:has_refs(): assert ret, (
┃        > AssertionError: fz_pixmap has fz_keep_pixmap() but have not found size/location of .refs member. type_.spelling='fz_pixmap' base_type_cursor.spelling='fz_pixmap': include/mupdf/fitz/color.h:50
```
Putting in draft in the meantime...
