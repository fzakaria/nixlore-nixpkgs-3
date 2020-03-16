From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Mon, 16 Mar 2020 03:17:18 +0000
Message-ID: <81626.c599325843@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-599325843
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried enabling the build tests but a different test fails there:

```python
 1/53 gjs:C / API tests                       OK       4.24 s
 2/53 gjs:Scripts / CommandLine               OK       3.66 s
 3/53 gjs:Scripts / Warnings                  OK       0.90 s
 4/53 gjs:JS / self                           OK       0.16 s
 5/53 gjs:JS / ByteArray                      OK       0.18 s
 6/53 gjs:JS / Exceptions                     OK       0.22 s
 7/53 gjs:JS / Format                         OK       0.18 s
 8/53 gjs:JS / Fundamental                    OK       0.29 s
 9/53 gjs:JS / Gettext                        OK       0.23 s
10/53 gjs:JS / GIMarshalling                  OK       0.49 s
11/53 gjs:JS / Gio                            ERROR    0.34 s 
12/53 gjs:JS / GLib                           OK       0.25 s
13/53 gjs:JS / GObject                        OK       0.18 s
14/53 gjs:JS / GObjectClass                   OK       0.33 s
15/53 gjs:JS / GObjectInterface               OK       0.35 s
16/53 gjs:JS / GTypeClass                     OK       0.15 s
17/53 gjs:JS / Importer                       OK       0.12 s
18/53 gjs:JS / Introspection                  OK       0.23 s
19/53 gjs:JS / Lang                           OK       0.23 s
20/53 gjs:JS / LegacyByteArray                OK       0.18 s
21/53 gjs:JS / LegacyClass                    OK       0.23 s
22/53 gjs:JS / LegacyGObject                  OK       0.27 s
23/53 gjs:JS / Mainloop                       OK       0.28 s
24/53 gjs:JS / Namespace                      OK       0.18 s
25/53 gjs:JS / Package                        OK       0.18 s
26/53 gjs:JS / ParamSpec                      OK       0.18 s
27/53 gjs:JS / Regress                        OK       0.44 s
28/53 gjs:JS / Signals                        OK       0.19 s
29/53 gjs:JS / System                         OK       0.16 s
30/53 gjs:JS / Tweener                        OK       0.28 s
31/53 gjs:JS / WarnLib                        OK       0.13 s
32/53 gjs:JS / Cairo                          OK       0.93 s
33/53 gjs:JS / Gtk                            OK       0.28 s
34/53 gjs:JS / GObjectDestructionAccess       OK       0.34 s
35/53 gjs:JS / LegacyGtk                      OK       0.44 s
36/53 gjs:dbus / GDBus                        OK       0.40 s
37/53 gjs:Debugger / backtrace command        OK       0.13 s
38/53 gjs:Debugger / breakpoint command       OK       0.13 s
39/53 gjs:Debugger / continue command         OK       0.14 s
40/53 gjs:Debugger / delete command           OK       0.13 s
41/53 gjs:Debugger / detach command           OK       0.12 s
42/53 gjs:Debugger / down-up command          OK       0.15 s
43/53 gjs:Debugger / finish command           OK       0.13 s
44/53 gjs:Debugger / frame command            OK       0.13 s
45/53 gjs:Debugger / keys command             OK       0.13 s
46/53 gjs:Debugger / next command             OK       0.14 s
47/53 gjs:Debugger / print command            OK       0.14 s
48/53 gjs:Debugger / quit command             OK       0.13 s
49/53 gjs:Debugger / return command           OK       0.08 s
50/53 gjs:Debugger / set command              OK       0.12 s
51/53 gjs:Debugger / step command             OK       0.12 s
52/53 gjs:Debugger / throw command            OK       0.13 s
53/53 gjs:Debugger / until command            OK       0.13 s

Ok:                   52
Expected Fail:         0
Fail:                  1
Unexpected Pass:       0
Skipped:               0
Timeout:               0


The output from the failed tests:

11/53 gjs:JS / Gio                            ERROR    0.34 s

--- command ---
03:15:54 GI_TYPELIB_PATH='/build/gjs-1.64.0/build:/build/gjs-1.64.0/build/installed-tests/js:/nix/store/7awq68m7syzz5c0s8sk8fqdhj0kh5ysl-gobject-introspection-1.64.0/lib/girepository-1.0:/nix/store/ar4ifs8vg8cy1nv69glgk5l4bjz9xlvd-atk-2.35.1/lib/girepository-1.0:/nix/store/x4h5fbbc0cv9919ha6vb800srj0mhv6v-gdk-pixbuf-2.40.0/lib/girepository-1.0:/nix/store/c4knbbkqfjchr6nsszazgmi5nhf1lbml-gsettings-desktop-schemas-3.36.0/lib/girepository-1.0:/nix/store/bwyffil6f1bwy9ap55pjd580nykrk3b4-pango-1.44.7/lib/girepository-1.0:/nix/store/j5n3z7z9kaf305f20w3nn35l1wdhfjcp-gtk+3-3.24.14/lib/girepository-1.0:/nix/store/7awq68m7syzz5c0s8sk8fqdhj0kh5ysl-gobject-introspection-1.64.0/lib/girepository-1.0:/nix/store/ar4ifs8vg8cy1nv69glgk5l4bjz9xlvd-atk-2.35.1/lib/girepository-1.0:/nix/store/x4h5fbbc0cv9919ha6vb800srj0mhv6v-gdk-pixbuf-2.40.0/lib/girepository-1.0:/nix/store/c4knbbkqfjchr6nsszazgmi5nhf1lbml-gsettings-desktop-schemas-3.36.0/lib/girepository-1.0:/nix/store/bwyffil6f1bwy9ap55pjd580nykrk3b4-pango-1.44.7/lib/girepository-1.0:/nix/store/j5n3z7z9kaf305f20w3nn35l1wdhfjcp-gtk+3-3.24.14/lib/girepository-1.0:/nix/store/7awq68m7syzz5c0s8sk8fqdhj0kh5ysl-gobject-introspection-1.64.0/lib/girepository-1.0:/nix/store/ar4ifs8vg8cy1nv69glgk5l4bjz9xlvd-atk-2.35.1/lib/girepository-1.0:/nix/store/x4h5fbbc0cv9919ha6vb800srj0mhv6v-gdk-pixbuf-2.40.0/lib/girepository-1.0:/nix/store/c4knbbkqfjchr6nsszazgmi5nhf1lbml-gsettings-desktop-schemas-3.36.0/lib/girepository-1.0:/nix/store/bwyffil6f1bwy9ap55pjd580nykrk3b4-pango-1.44.7/lib/girepository-1.0:/nix/store/j5n3z7z9kaf305f20w3nn35l1wdhfjcp-gtk+3-3.24.14/lib/girepository-1.0:/nix/store/7awq68m7syzz5c0s8sk8fqdhj0kh5ysl-gobject-introspection-1.64.0/lib/girepository-1.0:/nix/store/ar4ifs8vg8cy1nv69glgk5l4bjz9xlvd-atk-2.35.1/lib/girepository-1.0:/nix/store/x4h5fbbc0cv9919ha6vb800srj0mhv6v-gdk-pixbuf-2.40.0/lib/girepository-1.0:/nix/store/c4knbbkqfjchr6nsszazgmi5nhf1lbml-gsettings-desktop-schemas-3.36.0/lib/girepository-1.0:/nix/store/bwyffil6f1bwy9ap55pjd580nykrk3b4-pango-1.44.7/lib/girepository-1.0:/nix/store/j5n3z7z9kaf305f20w3nn35l1wdhfjcp-gtk+3-3.24.14/lib/girepository-1.0:/nix/store/7awq68m7syzz5c0s8sk8fqdhj0kh5ysl-gobject-introspection-1.64.0/lib/girepository-1.0:/nix/store/ar4ifs8vg8cy1nv69glgk5l4bjz9xlvd-atk-2.35.1/lib/girepository-1.0:/nix/store/x4h5fbbc0cv9919ha6vb800srj0mhv6v-gdk-pixbuf-2.40.0/lib/girepository-1.0:/nix/store/c4knbbkqfjchr6nsszazgmi5nhf1lbml-gsettings-desktop-schemas-3.36.0/lib/girepository-1.0:/nix/store/bwyffil6f1bwy9ap55pjd580nykrk3b4-pango-1.44.7/lib/girepository-1.0:/nix/store/j5n3z7z9kaf305f20w3nn35l1wdhfjcp-gtk+3-3.24.14/lib/girepository-1.0' LD_LIBRARY_PATH='/build/gjs-1.64.0/build:/build/gjs-1.64.0/build/installed-tests/js' GJS_USE_UNINSTALLED_FILES='1' LSAN_OPTIONS='exitcode=23,suppressions=/build/gjs-1.64.0/installed-tests/extra/lsan.supp' ENABLE_GTK='yes' LC_ALL='C.utf8' GSETTINGS_SCHEMA_DIR='/build/gjs-1.64.0/build/installed-tests/js' NO_AT_BRIDGE='1' G_FILENAME_ENCODING='latin1' GJS_PATH='' G_DEBUG='fatal-warnings,fatal-criticals' TOP_BUILDDIR='/build/gjs-1.64.0/build' /build/gjs-1.64.0/build/installed-tests/js/minijasmine /build/gjs-1.64.0/build/../installed-tests/js/testGio.js
--- Listing only the last 100 lines from a long log. ---
    JS G OBJ: Defining method set_flags in prototype for GSettings (Gio.Settings)
    JS G OBJ: Defining method set_int in prototype for GSettings (Gio.Settings)
    JS G OBJ: Defining method set_int64 in prototype for GSettings (Gio.Settings)
    JS G OBJ: Defining method set_string in prototype for GSettings (Gio.Settings)
    JS G OBJ: Defining method set_strv in prototype for GSettings (Gio.Settings)
    JS G OBJ: Defining method set_uint in prototype for GSettings (Gio.Settings)
    JS G OBJ: Defining method set_uint64 in prototype for GSettings (Gio.Settings)
    JS G OBJ: Defining method set_value in prototype for GSettings (Gio.Settings)
     JS G NS: Defined namespace 'Gio' 0xbcfe3688370 in GIRepository 0xbcfe36880d0
     JS G NS: Found info type FLAGS for 'ParamFlags' in namespace 'GObject'
   JS G ENUM: Defining enum value READABLE (fixed from readable) 1
   JS G ENUM: Defining enum value WRITABLE (fixed from writable) 2
   JS G ENUM: Defining enum value READWRITE (fixed from readwrite) 3
   JS G ENUM: Defining enum value CONSTRUCT (fixed from construct) 4
   JS G ENUM: Defining enum value CONSTRUCT_ONLY (fixed from construct_only) 8
   JS G ENUM: Defining enum value LAX_VALIDATION (fixed from lax_validation) 16
   JS G ENUM: Defining enum value STATIC_NAME (fixed from static_name) 32
   JS G ENUM: Defining enum value PRIVATE (fixed from private) 32
   JS G ENUM: Defining enum value STATIC_NICK (fixed from static_nick) 64
   JS G ENUM: Defining enum value STATIC_BLURB (fixed from static_blurb) 128
   JS G ENUM: Defining enum value EXPLICIT_NOTIFY (fixed from explicit_notify) 1073741824
   JS G ENUM: Defining enum value DEPRECATED (fixed from deprecated) 2147483648
   JS G ENUM: Defining GObject.ParamFlags as 0x9e73180e8d8
     JS G NS: Found info type FUNCTION for 'param_spec_boolean' in namespace 'GObject'
    JS G PRM: Wrapping GParamBoolean 'boolval' on (null) with JSObject
    JS G PRM: JSObject created with param instance 0x447b70 type GParamBoolean
    JS G OBJ: Defined class for Gjs_Foo (Gjs_Foo), prototype 0xbcfe3688c70, JSClass 0x7ffff7fc7560, in object 0x9e731800828
      JS CTX: Script evaluation succeeded
     JS G NS: Found info type FUNCTION for 'idle_add' in namespace 'GLib'
     JS G NS: Found info type CONSTANT for 'PRIORITY_DEFAULT' in namespace 'GLib'
    JS G BXD: Defining method run in prototype for GLib.MainLoop
    JS G OBJ: Defining method append in prototype for GListStore (Gio.ListStore)
    JS G OBJ: Defining method get_n_items in prototype for GListStore (Gio.ListStore)
    JS G OBJ: Defining method get_item in prototype for GListStore (Gio.ListStore)
     JS G NS: Found info type STRUCT for 'SettingsSchemaSource' in namespace 'Gio'
    JS G BXD: Defined class for SettingsSchemaSource (GSettingsSchemaSource), prototype 0xbcfe3688cd0, JSClass 0x7ffff7fc7100, in object 0xbcfe3688370
    JS G BXD: Defining method lookup in prototype for Gio.SettingsSchemaSource
    JS G BXD: Defining method get_path in prototype for Gio.SettingsSchema
    JS G BXD: Defining method get_id in prototype for Gio.SettingsSchema
    JS G BXD: Defining method list_keys in prototype for Gio.SettingsSchema
     JS G NS: Found info type FLAGS for 'SettingsBindFlags' in namespace 'Gio'
   JS G ENUM: Defining enum value DEFAULT (fixed from default) 0
   JS G ENUM: Defining enum value GET (fixed from get) 1
   JS G ENUM: Defining enum value SET (fixed from set) 2
   JS G ENUM: Defining enum value NO_SENSITIVITY (fixed from no_sensitivity) 4
   JS G ENUM: Defining enum value GET_NO_CHANGES (fixed from get_no_changes) 8
   JS G ENUM: Defining enum value INVERT_BOOLEAN (fixed from invert_boolean) 16
   JS G ENUM: Defining Gio.SettingsBindFlags as 0x9e7318181b8
    JS G BXD: Defining method has_key in prototype for Gio.SettingsSchema
    JS G BXD: Defining method classify in prototype for GLib.Variant
    JS G BXD: Defining method n_children in prototype for GLib.Variant
    JS G BXD: Defining method get_child_value in prototype for GLib.Variant
    JS G BXD: Defining method get_int32 in prototype for GLib.Variant
    JS G BXD: Defining method get_boolean in prototype for GLib.Variant
    JS G OBJ: Defined class for GSettingsAction (GSettingsAction), prototype 0x13d5165266a0, JSClass 0x7ffff7fc7560, in object 0xbcfe367abc0
     JS G NS: Found info type STRUCT for 'SettingsSchemaKey' in namespace 'Gio'
    JS G BXD: Defined class for SettingsSchemaKey (GSettingsSchemaKey), prototype 0x13d516526760, JSClass 0x7ffff7fc7100, in object 0xbcfe3688370
     JS G NS: Found info type FUNCTION for 'timeout_add' in namespace 'GLib'
    JS G BXD: Defining method quit in prototype for GLib.MainLoop
      JS CTX: Script evaluation succeeded
      JS CTX: Script returned integer code 1
   JS MEMORY: Memory report: before destroying context
   JS MEMORY:   376 objects currently alive
   JS MEMORY:               boxed_instance = 53
   JS MEMORY:              boxed_prototype = 9
   JS MEMORY:                      closure = 0
   JS MEMORY:                     function = 164
   JS MEMORY:         fundamental_instance = 0
   JS MEMORY:        fundamental_prototype = 0
   JS MEMORY:              gerror_instance = 0
   JS MEMORY:             gerror_prototype = 0
   JS MEMORY:                     importer = 2
   JS MEMORY:                    interface = 1
   JS MEMORY:                       module = 10
   JS MEMORY:                           ns = 4
   JS MEMORY:              object_instance = 121
   JS MEMORY:             object_prototype = 10
   JS MEMORY:                        param = 1
   JS MEMORY:                         repo = 1
   JS MEMORY:               union_instance = 0
   JS MEMORY:              union_prototype = 0
      JS CTX: JS shutdown sequence
      JS CTX: Stopping profiler
      JS CTX: Shutting down toggle queue
      JS CTX: Notifying reference holders of GjsContext dispose
      JS CTX: Checking unhandled promise rejections
      JS CTX: Releasing cached JS wrappers
      JS CTX: Final triggered GC
      JS CTX: Destroying JS context
      JS CTX: Releasing all native objects
      JS CTX: Disabling auto GC
      JS CTX: Ending trace on global object
      JS CTX: Freeing allocated resources
      JS CTX: JS context destroyed
   JS MEMORY: Memory report: after destroying context
   JS MEMORY:   0 objects currently alive

(test program exited with status code 1)
-------
```

compared to the installed tests:

```
Running test: gjs/testGObjectClass.test
1..54
ok 1 GObject class with decorator throws an error when not used with a GObject-derived class
ok 2 GObject class with decorator throws an error when used with an abstract class
ok 3 GObject class with decorator constructs with default values for properties
ok 4 GObject class with decorator constructs with a hash of property values
ok 5 GObject class with decorator warns if more than one argument passed to the default constructor
ok 6 GObject class with decorator throws an error if the first argument to the default constructor is not a property hash
ok 7 GObject class with decorator accepts a property hash that is not a plain object
ok 8 GObject class with decorator constructs with property values from Gtk.Builder
ok 9 GObject class with decorator has a name
ok 10 GObject class with decorator has a notify signal
ok 11 GObject class with decorator can define its own signals
ok 12 GObject class with decorator passes emitted arguments to signal handlers
ok 13 GObject class with decorator can return values from signals
ok 14 GObject class with decorator does not call first-wins signal handlers after one returns a value
ok 15 GObject class with decorator gets the return value of the default handler
ok 16 GObject class with decorator calls run-last default handler last
ok 17 GObject class with decorator can inherit from something that's not GObject.Object
ok 18 GObject class with decorator can implement an interface
ok 19 GObject class with decorator can implement interface vfuncs
ok 20 GObject class with decorator can be a subclass
ok 21 GObject class with decorator can have any valid class name
ok 22 GObject class with decorator calls its _instance_init() function while chaining up in constructor
ok 23 GObject class with decorator can have an interface-valued property
ok 24 GObject class with decorator can override a property from the parent class
ok 25 GObject class with decorator cannot override a non-existent property
ok 26 GObject class with decorator does not pollute the wrong prototype with GObject properties
ok 27 GObject class with decorator resolves properties from interfaces
ok 28 GObject class with decorator has a toString() defintion
ok 29 GObject virtual function can have its property read
ok 30 GObject virtual function can have its property overridden with an anonymous function
ok 31 GObject virtual function can access the parent prototype with super()
ok 32 GObject virtual function handles non-existing properties
ok 33 GObject virtual function gracefully bails out when overriding an unsupported vfunc type
ok 34 GObject creation using base classes without registered GType fails when trying to instantiate a class that inherits from a GObject type
ok 35 GObject creation using base classes without registered GType fails when trying to register a GObject class that inherits from a non-GObject type
ok 36 Register GType name uses the class name
ok 37 Register GType name uses the sanitized class name
ok 38 Register GType name use the file path and class name
ok 39 Register GType name use the file path and sanitized class name
ok 40 Register GType name use provided class name
ok 41 Register GType name sanitizes user provided class name
ok 42 Signal handler matching finds handlers by signal ID
ok 43 Signal handler matching finds handlers by signal detail
ok 44 Signal handler matching finds handlers by callback
ok 45 Signal handler matching finds handlers by a combination of parameters
ok 46 Signal handler matching blocks a handler by callback
ok 47 Signal handler matching blocks multiple handlers by callback
ok 48 Signal handler matching blocks handlers by a combination of parameters
ok 49 Signal handler matching disconnects a handler by callback
ok 50 Signal handler matching blocks multiple handlers by callback
ok 51 Signal handler matching blocks handlers by a combination of parameters
not ok 52 Signal handler matching blocks a handler by callback, convenience method
# Message: Expected 0 to equal 1.
# Stack:
#   @/nix/store/ybggba185qmznplx4kdmql8ign8655mi-gjs-1.64.0-installedTests/libexec/gjs/installed-tests/js/testGObjectClass.js:690:73
# Message: Expected spy handleEmpty to have been called.
# Stack:
#   @/nix/store/ybggba185qmznplx4kdmql8ign8655mi-gjs-1.64.0-installedTests/libexec/gjs/installed-tests/js/testGObjectClass.js:692:29
ok 53 Signal handler matching disconnects a handler by callback, convenience method
ok 54 Signal handler matching does not support disconnecting a handler by callback data
# Test script failed; see test log for assertions
FAIL: gjs/testGObjectClass.test (Child process exited with code 1)

```
