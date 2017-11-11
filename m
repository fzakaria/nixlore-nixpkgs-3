From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken PCRE JIT in PHP SAPI module for Apache
Date: Sat, 11 Nov 2017 09:43:39 +0000
Message-ID: <31499.c343652905@nixpkgs.nixlore.dev>
In-Reply-To: <31499@nixpkgs.nixlore.dev>
References: <31499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31499#issuecomment-343652905
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone wants to try that theory out, apply a patch to `main/php_compat.h` to add more of those 
````
#define pcre_compile                    php_pcre_compile
````
crud for all the rest of the buggy PCRE symbols:
````
   489: 00000000001f0870    36 FUNC    GLOBAL DEFAULT   11 pcre_jit_stack_free
  1375: 00000000001f12d0  2639 FUNC    GLOBAL DEFAULT   11 pcre_get_compiled_regex_c
  1946: 00000000001f0520   421 FUNC    GLOBAL DEFAULT   11 pcre_jit_exec
  2431: 00000000001f08c0   137 FUNC    GLOBAL DEFAULT   11 pcre_jit_free_unused_memo
  2465: 00000000001f1d20    92 FUNC    GLOBAL DEFAULT   11 pcre_get_compiled_regex
  2506: 0000000001068bb8     8 OBJECT  GLOBAL DEFAULT   26 pcre_stack_guard
  2675: 00000000001f1d80   108 FUNC    GLOBAL DEFAULT   11 pcre_get_compiled_regex_e
  2792: 00000000010845ec     4 OBJECT  GLOBAL DEFAULT   26 pcre_globals_id
  3527: 00000000001f0750   283 FUNC    GLOBAL DEFAULT   11 pcre_jit_stack_alloc
  3815: 00000000001c8a70    50 FUNC    GLOBAL DEFAULT   11 pcre_free_study
  4273: 00000000001f08a0    29 FUNC    GLOBAL DEFAULT   11 pcre_assign_jit_stack
 18504: 00000000001f0870    36 FUNC    GLOBAL DEFAULT   11 pcre_jit_stack_free
 19390: 00000000001f12d0  2639 FUNC    GLOBAL DEFAULT   11 pcre_get_compiled_regex_c
 19961: 00000000001f0520   421 FUNC    GLOBAL DEFAULT   11 pcre_jit_exec
 20446: 00000000001f08c0   137 FUNC    GLOBAL DEFAULT   11 pcre_jit_free_unused_memo
 20480: 00000000001f1d20    92 FUNC    GLOBAL DEFAULT   11 pcre_get_compiled_regex
 20521: 0000000001068bb8     8 OBJECT  GLOBAL DEFAULT   26 pcre_stack_guard
 20690: 00000000001f1d80   108 FUNC    GLOBAL DEFAULT   11 pcre_get_compiled_regex_e
 20807: 00000000010845ec     4 OBJECT  GLOBAL DEFAULT   26 pcre_globals_id
 21542: 00000000001f0750   283 FUNC    GLOBAL DEFAULT   11 pcre_jit_stack_alloc
 21830: 00000000001c8a70    50 FUNC    GLOBAL DEFAULT   11 pcre_free_study
 22287: 00000000001f08a0    29 FUNC    GLOBAL DEFAULT   11 pcre_assign_jit_stack
````
