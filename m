From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibmm: 2.62.0 -> 2.64.2
Date: Fri, 08 May 2020 06:16:33 +0000
Message-ID: <86890.c625653447@nixpkgs.nixlore.dev>
In-Reply-To: <86890@nixpkgs.nixlore.dev>
References: <86890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86890#issuecomment-625653447
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should have witched to meson:
```
	(https://ftp.gnome.org/pub/GNOME/sources/glibmm/2.63/glibmm-2.63.1.news)
	2.63.1: (unstable):
	Distro packagers should probably not package this yet.
	
	Glib:
	* ustring: Fix memory leak in make_valid()
	  Use convert_return_gchar_ptr_to_*() in a couple of methods
	  (Martin Ejdestig) Merge request !11
	* Add ustring::sprintf(), wrapping g_strdup_printf()
	  (Daniel Boles) Issue #21
	* Fix callback races in glibmm when GSource is destructed
	  (Dainis Jonitis) Issue #41
	* Checksum, Datetime, TimeZone: Declare as _CLASS_BOXEDTYPE
	  (Kjell Ahlstedt)
	* Property: Add const get_proxy() returning ReadOnly
	  Getting Proxy from ReadOnly is const
	  (Daniel Boles) Issue #44
	* Property: Update for compatibility with Gtk::Builder
	  (Kjell Ahlstedt)
	* Fix memory leak in Variant<std::tuple<>>::create()
	  (Van de Bugger, Kjell Ahlstedt) Issue #48
	* Remove TimeVal
	  (Kjell Ahlstedt)
	
	Gio:
	* Add Application::add_option_group()
	  (Kjell Ahlstedt Issue #46 (Patrick Storz)
	* DBus::Object: Fix refcounts in some vfuncs
	  (Kjell Ahlstedt)
	* Gio::DBus: Add ObjectProxy, ObjectSkeleton, ObjectManager,
	  ObjectManagerClient, ObjectManagerServer
	  (Kjell Ahlstedt) Issue #43 (Martin Ejdestig)
	* Drive, MountOperation, ThemedIcon, TlsDatabase, VolumeMonitor:
	  Fix ownership of some lists and arrays (Fixes memory leaks
	  and dangling pointers)
	  (Kjell Ahlstedt)
	* Add SocketControlMessage::add_deserialize_func()
	  (Kjell Ahlstedt) Issue #52 (Ankur deep jaiswal)
	
	gmmproc:
	* Update for new glib deprecation macros
	  (Kjell Ahlstedt)
	
	Build:
	* Doxyfile.in: Remove unused configuration constants
	  (Kjell Ahlstedt) Issue #22
	* Require glib-2.0 >= 2.61.2
	  (Kjell Ahlstedt)
	* Change the ABI to glibmm-2.64
	  (Kjell Ahlstedt)
	
	Documentation:
	* Glib::init(), Gio::init(): Improve the documentation
	  (Kjell Ahlstedt) Issue #49 (Van de Bugger)
	* Glib::ustring can't always replace std::string
	  (Kjell Ahlstedt) Issue #47 (Patrick Storz)
	
	
	
	
	(https://ftp.gnome.org/pub/GNOME/sources/glibmm/2.64/glibmm-2.64.0.news)
	2.64.0 (stable):
	
	Glib:
	* Add get_user_runtime_dir()
	  (scx) Issue #57, merge request !14
	* Add get_host_name()
	  (scx) Issue #58, merge request !15
	* MainContext: Add push/pop/get_thread_default()
	  (Kjell Ahlstedt) Issue #56 (Yackie-Yang)
	* Add StdStringView and UStringView
	  Use them in build_filename()
	  (Thomas Holder, Kjell Ahlstedt) Issue #34
	* Regex: match(), match_all(): Deprecate rvalue string references
	  (Thomas Holder, Kjell Ahlstedt) Issue #66, merge request !26
	* Add Glib::canonicalize_filename()
	  (Kjell Ahlstedt) Issue #59 (Patrick Storz)
	* ustring: Fix insert(iterator, In, In)
	  (Thomas Holder) Merge request !19
	
	Gio:
	* DBus::Connection: Make the wrap() function thread-safe
	  (Kjell Ahlstedt) Issue #56 (Yackie-Yang)
	* DBus::Message::get_unix_fd_list(): Add refreturn
	  (Kjell Ahlstedt) Issue #68 (kr.woaini)
	
	gmmproc:
	* Add optional decl_prefix parameter to _CLASS_BOXEDTYPE,
	  _CLASS_BOXEDTYPE_STATIC, _CLASS_GOBJECT, _CLASS_INTERFACE,
	  _CLASS_OPAQUE_COPYABLE, _CLASS_OPAQUE_REFCOUNTED, _WRAP_GERROR
	  Used for adding GLIBMM_API or similar for MS Visual C++
	  (Chun-wei Fan)
	
	Build:
	* Add Meson support
	  (Chun-wei Fan, Kjell Ahlstedt) Merge request !28
	* Drop gendef from Windows builds
	  (Chun-wei Fan) Issue #12 (Mikhail Titov), merge request !30
	
	Documentation:
	* Correct spelling of spawn_async_with_pipes()
	  (Mike Fleetwood) Merge request !16
	* Glib::Binding: Several doc improvements
	  (Daniel Boles) Merge request !17
	* Glib::Binding: Explain why SlotTransform takes GValue*
	  (Kjell Ahlstedt) Issue #61 (Daniel Boles)
	* Regex: Note that Glib::ustring must be used in match methods
	  (Kjell Ahlstedt) Issue #66, merge request !26
	* Gio::AsyncResult: Improve the class description
	  (Kjell Ahlstedt) Issue #27 (Alberto Mardegan)
	
	
	2.62.0 (stable):
	
	Glib:
	* Add ustring::make_valid()
	  (Krzysztof Piecuch) Bug #780075
	  (Martin Ejdestig) Merge request !11
	  Issue #40 (Tanu Kaskinen)
	* Use convert_return_gchar_ptr_to_*() in a couple of ustring methods
	
	
	(https://ftp.gnome.org/pub/GNOME/sources/glibmm/2.64/glibmm-2.64.1.news)
	2.64.1: (stable):
	
	Glib:
	* Add missing #includes
	  (Kjell Ahlstedt) Issue #69 (Kalev Lember)
	
	
	
	
	(https://ftp.gnome.org/pub/GNOME/sources/glibmm/2.64/glibmm-2.64.2.news)
	2.64.2: (stable):
	
	Glib:
	* build_filename(): Fix the template overload
	  (Kjell Ahlstedt) Issue #71 (Kalev Lember)
	
	Build:
	* Meson build: Install generate_extra_defs.h
	  (Kjell Ahlstedt) Issue #70 (Jan Alexander Steffens)
```
