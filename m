From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Thu, 02 Aug 2018 04:51:50 +0000
Message-ID: <44217.c409805016@nixpkgs.nixlore.dev>
In-Reply-To: <44217@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#issuecomment-409805016
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much for merging this, @jtojnar!

By the way, I just discovered a one-line kludge that allows me to actually compile things with Builder, so long as my environment was set up correctly before I launched Builder:

```
--- a/src/libide/buildsystem/ide-build-pipeline.c
+++ b/src/libide/buildsystem/ide-build-pipeline.c
@@ -2773,7 +2773,7 @@ ide_build_pipeline_create_launcher (IdeBuildPipeline  *self,
     {
       IdeEnvironment *env = ide_configuration_get_environment (self->configuration);

-      ide_subprocess_launcher_set_clear_env (ret, TRUE);
+      ide_subprocess_launcher_set_clear_env (ret, FALSE);
       ide_subprocess_launcher_overlay_environment (ret, env);
       /* Always ignore V=1 from configurations */
       ide_subprocess_launcher_setenv (ret, "V", "0", TRUE);
```

I'm pretty sure they'll never take this patch upstream. I'm not even sure it's a good idea in Nix. But at least it highlights precisely where I've been having trouble.

I'll still see if I can implement Christian Hergert's suggestion, of writing a plugin that allows a project to set its own environment, whether that's via nix-shell or direnv or whatever.
