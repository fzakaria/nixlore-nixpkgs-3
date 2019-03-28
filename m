From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Thu, 28 Mar 2019 01:49:03 +0000
Message-ID: <57027.c477412214@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-477412214
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So gnome-builder was missing `glade`, but after adding it we're getting an error which I'm pretty stuck on (this is with `-Wno-error=format`):

  click to expand failure
```
/nix/store/ghzg4kg0sjif58smj2lfm2bdvjwim85y-gcc-wrapper-7.4.0/bin/cc -Isrc/libide/foundry/efabc58@@ide-foundry-3.32@sta -Isrc/l>
In file included from ../src/libide/core/ide-context.h:27:0,
                 from ../src/libide/core/libide-core.h:27,
                 from ../src/libide/code/libide-code.h:23,
                 from ../src/libide/foundry/ide-build-manager.c:27:
../src/libide/foundry/ide-build-manager.c: In function 'ide_build_manager_ensure_toolchain_cb':
../src/libide/core/ide-object.h:154:118: error: expected ')' before '__VA_OPT__'
 #define ide_object_warning(instance, format, ...) ide_object_log(instance, G_LOG_LEVEL_WARNING, G_LOG_DOMAIN, format __VA_OPT_>
                                                                                                                      ^
../src/libide/foundry/ide-build-manager.c:394:7: note: in expansion of macro 'ide_object_warning'
       ide_object_warning (self,
       ^~~~~~~~~~~~~~~~~~
../src/libide/foundry/ide-build-manager.c:395:29: warning: format '%s' expects a matching 'char *' argument [-Wformat=]
                           _("Failed to initialize build pipeline: %s"),
                             ^
../src/libide/core/ide-object.h:154:111: note: in definition of macro 'ide_object_warning'
../src/libide/core/ide-object.h:154:111: note: in definition of macro 'ide_object_warning'
 #define ide_object_warning(instance, format, ...) ide_object_log(instance, G_LOG_LEVEL_WARNING, G_LOG_DOMAIN, format __VA_OPT_>
                                                                                                               ^~~~~~
../src/libide/foundry/ide-build-manager.c:395:27: note: in expansion of macro '_'
                           _("Failed to initialize build pipeline: %s"),
                           ^
In file included from ../src/libide/core/libide-core.h:27:0,
                 from ../src/libide/code/libide-code.h:23,
                 from ../src/libide/foundry/ide-build-manager.c:27:
../src/libide/foundry/ide-build-manager.c: In function 'ide_build_manager_device_get_info_cb':
../src/libide/core/ide-context.h:89:70: error: expected ')' before '__VA_OPT__'
   ide_object_log(instance, G_LOG_LEVEL_WARNING, G_LOG_DOMAIN, format __VA_OPT__(,) __VA_ARGS__)
                                                                      ^
../src/libide/foundry/ide-build-manager.c:524:7: note: in expansion of macro 'ide_context_warning'
       ide_context_warning (context,
       ^~~~~~~~~~~~~~~~~~~
../src/libide/foundry/ide-build-manager.c:525:30: warning: format '%s' expects a matching 'char *' argument [-Wformat=]
                            _("Failed to get device information: %s"),
                              ^
../src/libide/core/ide-context.h:89:63: note: in definition of macro 'ide_context_warning'
   ide_object_log(instance, G_LOG_LEVEL_WARNING, G_LOG_DOMAIN, format __VA_OPT__(,) __VA_ARGS__)
                                                               ^~~~~~
../src/libide/foundry/ide-build-manager.c:525:28: note: in expansion of macro '_'
                            _("Failed to get device information: %s"),
                            ^
In file included from ../src/libide/core/ide-context.h:27:0,
                 from ../src/libide/core/libide-core.h:27,
                 from ../src/libide/code/libide-code.h:23,
                 from ../src/libide/foundry/ide-build-manager.c:27:
../src/libide/foundry/ide-build-manager.c: In function 'ide_build_manager_build_targets_cb':
../src/libide/core/ide-object.h:154:118: error: expected ')' before '__VA_OPT__'
 #define ide_object_warning(instance, format, ...) ide_object_log(instance, G_LOG_LEVEL_WARNING, G_LOG_DOMAIN, format __VA_OPT_>
                                                                                                                      ^
../src/libide/foundry/ide-build-manager.c:1401:7: note: in expansion of macro 'ide_object_warning'
       ide_object_warning (pipeline, "%s", error->message);
       ^~~~~~~~~~~~~~~~~~
../src/libide/foundry/ide-build-manager.c:1401:37: warning: format '%s' expects a matching 'char *' argument [-Wformat=]
       ide_object_warning (pipeline, "%s", error->message);
                                     ^
../src/libide/core/ide-object.h:154:111: note: in definition of macro 'ide_object_warning'
 #define ide_object_warning(instance, format, ...) ide_object_log(instance, G_LOG_LEVEL_WARNING, G_LOG_DOMAIN, format __VA_OPT_>
```
