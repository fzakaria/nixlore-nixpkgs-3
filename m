From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Tue, 02 Jan 2018 13:54:54 +0000
Message-ID: <33270.c354771116@nixpkgs.nixlore.dev>
In-Reply-To: <33270@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#issuecomment-354771116
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With an upgraded glib and 3.27.3 we are getting this startup log. I will port your patch to 3.27.2 since upgrading glib to an unstable version seems even less reasonable then downgrading this to the old release.
```
 /nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/bin/gnome-builder                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             /home/andi/dev/nixos/nixpkgs
14:51:21.0794                                    (null)[ 13514]:  WARNING: Failed to load shared library '/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/libide-1.0.so' referenced by the typelib: /nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/libide-1.0.so: cannot open shared object file: No such file or directory
14:51:21.0796                                   libpeas[ 13514]:  WARNING: Error importing plugin 'valgrind_plugin':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/valgrind_plugin.py", line 31, in <module>
    class ValgrindWorkbenchAddin(GObject.Object, Ide.WorkbenchAddin):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:21.0796                                   libpeas[ 13514]:  WARNING: Error loading plugin 'valgrind_plugin'
14:51:21.0841                                   libpeas[ 13514]:  WARNING: Error importing plugin 'rustup_plugin':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/rustup_plugin.py", line 74, in <module>
    class RustUpWorkbenchAddin(GObject.Object, Ide.WorkbenchAddin):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:21.0841                                   libpeas[ 13514]:  WARNING: Error loading plugin 'rustup_plugin'
14:51:21.0844                                   libpeas[ 13514]:  WARNING: Error importing plugin 'rust_langserv_plugin':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/rust_langserv_plugin.py", line 40, in <module>
    class RustService(Ide.Object, Ide.Service):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:21.0844                                   libpeas[ 13514]:  WARNING: Error loading plugin 'rust_langserv_plugin'
14:51:21.0849                                   libpeas[ 13514]:  WARNING: Error importing plugin 'python_gi_imports_completion':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/python_gi_imports_completion.py", line 46, in <module>
    Ide.CompletionProvider):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:21.0849                                   libpeas[ 13514]:  WARNING: Error loading plugin 'python_gi_imports_completion'
14:51:21.0852                                   libpeas[ 13514]:  WARNING: Error importing plugin 'phpize_plugin':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/phpize_plugin.py", line 49, in <module>
    class PHPizeBuildSystem(Ide.Object, Ide.BuildSystem, Gio.AsyncInitable):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:21.0852                                   libpeas[ 13514]:  WARNING: Error loading plugin 'phpize_plugin'
14:51:21.0874                                   libpeas[ 13514]:  WARNING: Error importing plugin 'npm_plugin':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/npm_plugin.py", line 35, in <module>
    class NPMBuildSystem(Ide.Object, Ide.BuildSystem, Gio.AsyncInitable):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:21.0874                                   libpeas[ 13514]:  WARNING: Error loading plugin 'npm_plugin'
14:51:21.0876                                   libpeas[ 13514]:  WARNING: Error importing plugin 'mono_plugin':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/mono_plugin.py", line 14, in <module>
    class MonoPipelineAddin(Ide.Object, Ide.BuildPipelineAddin):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:21.0876                                   libpeas[ 13514]:  WARNING: Error loading plugin 'mono_plugin'
14:51:21.0886                                   libpeas[ 13514]:  WARNING: Error importing plugin 'meson_templates':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/meson_templates.py", line 38, in <module>
    class LibraryTemplateProvider(GObject.Object, Ide.TemplateProvider):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:21.0886                                   libpeas[ 13514]:  WARNING: Error loading plugin 'meson_templates'
14:51:21.0890                                   libpeas[ 13514]:  WARNING: Error importing plugin 'make_plugin':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/make_plugin.py", line 30, in <module>
    class MakeBuildSystem(Ide.Object, Ide.BuildSystem, Gio.AsyncInitable):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:21.0891                                   libpeas[ 13514]:  WARNING: Error loading plugin 'make_plugin'
/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py:204: Warning: cannot derive 'jhbuild_plugin+JhbuildRuntime' from non-derivable parent type 'void'
  _gi.type_register(cls, namespace.get('__gtype_name__'))
14:51:21.0895                                   libpeas[ 13514]:  WARNING: Error importing plugin 'jhbuild_plugin':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/jhbuild_plugin.py", line 30, in <module>
    class JhbuildRuntime(Ide.Runtime):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 213, in __init__
    super(GObjectMeta, cls).__init__(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 192, in __init__
    cls._type_register(cls.__dict__)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 204, in _type_register
    _gi.type_register(cls, namespace.get('__gtype_name__'))
RuntimeError: could not create new GType: jhbuild_plugin+JhbuildRuntime (subclass of void)
14:51:21.0895                                   libpeas[ 13514]:  WARNING: Error loading plugin 'jhbuild_plugin'
Warning: python3-lxml is not installed, no documentation will be available in Python auto-completion
14:51:22.0006                                   libpeas[ 13514]:  WARNING: Error importing plugin 'jedi_plugin':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/jedi_plugin.py", line 351, in <module>
    class JediCompletionProvider(Ide.Object, GtkSource.CompletionProvider, Ide.CompletionProvider):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:22.0006                                   libpeas[ 13514]:  WARNING: Error loading plugin 'jedi_plugin'
14:51:22.0036                                   libpeas[ 13514]:  WARNING: Error importing plugin 'html_preview':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/html_preview.py", line 104, in <module>
    class HtmlPreviewData(GObject.Object, Ide.ApplicationAddin):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:22.0036                                   libpeas[ 13514]:  WARNING: Error loading plugin 'html_preview'
14:51:22.0043                                   libpeas[ 13514]:  WARNING: Error importing plugin 'gjs_symbols':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/gjs_symbols.py", line 21, in <module>
    class JsSymbolNode(Ide.SymbolNode):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 213, in __init__
    super(GObjectMeta, cls).__init__(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 190, in __init__
    propertyhelper.install_properties(cls)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/_propertyhelper.py", line 400, in install_properties
    gproperties[prop.name] = prop.get_pspec_args()
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/_propertyhelper.py", line 374, in get_pspec_args
    raise NotImplementedError(ptype)
NotImplementedError: <GType void (4)>
14:51:22.0043                                   libpeas[ 13514]:  WARNING: Error loading plugin 'gjs_symbols'
14:51:22.0045                                   libpeas[ 13514]:  WARNING: Error importing plugin 'find_other_file':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/find_other_file.py", line 36, in <module>
    class FindOtherFile(GObject.Object, Ide.WorkbenchAddin):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:22.0045                                   libpeas[ 13514]:  WARNING: Error loading plugin 'find_other_file'
14:51:22.0048                                   libpeas[ 13514]:  WARNING: Error importing plugin 'eslint_plugin':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/eslint_plugin.py", line 46, in <module>
    class ESLintDiagnosticProvider(Ide.Object, Ide.DiagnosticProvider):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:22.0048                                   libpeas[ 13514]:  WARNING: Error loading plugin 'eslint_plugin'
14:51:22.0055                                   libpeas[ 13514]:  WARNING: Error importing plugin 'cargo_plugin':
Traceback (most recent call last):
  File "/nix/store/y95dd7cmw2xlf6hvg2j93b227pblpaaq-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/bs8qfsad6hkwknpyip0n8wakp1xsd1l3-gnome-builder-3.27.3/lib/gnome-builder/plugins/cargo_plugin.py", line 35, in <module>
    class CargoBuildSystem(Ide.Object, Ide.BuildSystem, Gio.AsyncInitable):
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/3jldqj0n6q0nnlz7r1gl58pk70pvbzy7-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
14:51:22.0055                                   libpeas[ 13514]:  WARNING: Error loading plugin 'cargo_plugin'
^C
```
