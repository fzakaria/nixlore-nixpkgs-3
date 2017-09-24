From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guile-modules: add vyp as maintainer to unmaintained guile modules
Date: Sun, 24 Sep 2017 13:59:56 +0000
Message-ID: <29732.c331711946@nixpkgs.nixlore.dev>
In-Reply-To: <29732@nixpkgs.nixlore.dev>
References: <29732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29732#issuecomment-331711946
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you take a look at `guile-gnome`. It fails to build for me:

```
guile-runtime.c:357:3: error: 'scm_class_generic' is deprecated [-Werror=deprecated-declarations]
   } else if (scm_is_true (scm_call_2 (is_a_p_proc, scm_variable_ref (var),
   ^
In file included from /nix/store/kb01d4sfmbay1bdwnvnay536jvimlxn4-guile-2.2.0-dev/include/guile/2.2/libguile.h:128:0,
                 from ../../guile/g-wrap/guile-compatibility.h:25,
                 from guile-runtime.c:32:
/nix/store/kb01d4sfmbay1bdwnvnay536jvimlxn4-guile-2.2.0-dev/include/guile/2.2/libguile/deprecated.h:174:20: note: declared here
 SCM_DEPRECATED SCM scm_class_generic;
                    ^~~~~~~~~~~~~~~~~
guile-runtime.c:367:28: error: 'scm_class_generic' is deprecated [-Werror=deprecated-declarations]
                            scm_list_5 (scm_class_generic,
                            ^~~~~~~~~~
In file included from /nix/store/kb01d4sfmbay1bdwnvnay536jvimlxn4-guile-2.2.0-dev/include/guile/2.2/libguile.h:128:0,
                 from ../../guile/g-wrap/guile-compatibility.h:25,
                 from guile-runtime.c:32:
/nix/store/kb01d4sfmbay1bdwnvnay536jvimlxn4-guile-2.2.0-dev/include/guile/2.2/libguile/deprecated.h:174:20: note: declared here
 SCM_DEPRECATED SCM scm_class_generic;
                    ^~~~~~~~~~~~~~~~~
guile-runtime.c: In function 'gw_guile_handle_wrapper_error':
guile-runtime.c:759:7: error: 'scm_memory_error' is deprecated [-Werror=deprecated-declarations]
       scm_memory_error(func_name);
       ^~~~~~~~~~~~~~~~
In file included from /nix/store/kb01d4sfmbay1bdwnvnay536jvimlxn4-guile-2.2.0-dev/include/guile/2.2/libguile.h:128:0,
                 from ../../guile/g-wrap/guile-compatibility.h:25,
                 from guile-runtime.c:32:
/nix/store/kb01d4sfmbay1bdwnvnay536jvimlxn4-guile-2.2.0-dev/include/guile/2.2/libguile/deprecated.h:148:21: note: declared here
 SCM_DEPRECATED void scm_memory_error (const char *subr) SCM_NORETURN;
                     ^~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[4]: *** [Makefile:596: guile-runtime.lo] Error 1
```

I looks like it could be solved by disabling `-Werror=deprecated-declarations`
