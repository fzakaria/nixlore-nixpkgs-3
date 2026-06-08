From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.14.25 -> 22.4.1
Date: Mon, 08 Jun 2026 17:10:46 +0000
Message-ID: <487871.c4651479310@nixpkgs.nixlore.dev>
In-Reply-To: <487871@nixpkgs.nixlore.dev>
References: <487871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487871#issuecomment-4651479310
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260608171046.ge7VIEbcUKNnpjMQn7RmOqE7Ewz6pLz5E3mU_NGm4WA@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487871`
Commit: `626f6a773b2b88f441c3d4630baadd01f065b40d`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- animeko
- kaffeine
- libsForQt5.phonon-backend-vlc
- plasma5Packages.phonon-backend-vlc

  :x: 89 packages failed to build:

- amule
- amule-daemon
- amule-gui
- amule-web
- anilibria-winmaclinux
- arcan
- arcan-all-wrapped
- arcan-wrapped
- cantata
- castero
- cat9-wrapped
- ctune
- durden-wrapped
- eaglemode
- gemrb
- gmrender-resurrect
- gopro-tool
- jami
- kdePackages.elisa
- kdePackages.kasts
- kdePackages.phonon-vlc
- kphotoalbum
- libvlc
- libvlcpp
- megaglest
- mfaomp
- minitube
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- pympress
- python313Packages.python-vlc
- python314Packages.python-vlc
- reaper
- vlc
- vlc-bittorrent
- xarcan

  :white_check_mark: 4 packages built:

- gerbera
- libupnp
- mpd
- mpd-small

---

Error logs: `x86_64-linux`

amule
<pre>[ 44%] Built target ec
[ 44%] Building CXX object src/CMakeFiles/muleappcore.dir/PlatformSpecific.cpp.o
[ 44%] Building CXX object src/CMakeFiles/muleappcore.dir/RandomFunctions.cpp.o
[ 45%] Building CXX object src/CMakeFiles/muleappcore.dir/RC4Encrypt.cpp.o
[ 45%] Building CXX object src/CMakeFiles/muleappcore.dir/StateMachine.cpp.o
[ 46%] Building CXX object src/CMakeFiles/muleappcore.dir/TerminationProcessAmuleweb.cpp.o
[ 46%] Building CXX object src/CMakeFiles/muleappcore.dir/ThreadScheduler.cpp.o
[ 47%] Building CXX object src/CMakeFiles/muleappcore.dir/UPnPBase.cpp.o
/build/source/src/UPnPBase.cpp: In constructor &#x27;CUPnPControlPoint::CUPnPControlPoint(short unsigned int)&#x27;:
/build/source/src/UPnPBase.cpp:845:17: error: invalid &#x27;static_cast&#x27; from type &#x27;int (*)(Upnp_EventType_e, const void*, void*)&#x27; to type &#x27;Upnp_FunPtr&#x27; {aka &#x27;int (*)(Upnp_EventType_e, void*, void*)&#x27;}
  845 |                 static_cast&lt;Upnp_FunPtr&gt;(&amp;CUPnPControlPoint::Callback),
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [src/CMakeFiles/muleappcore.dir/build.make:345: src/CMakeFiles/muleappcore.dir/UPnPBase.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 47%] Linking CXX static library libmulesocket.a
[ 47%] Built target mulesocket
make[1]: *** [CMakeFiles/Makefile2:559: src/CMakeFiles/muleappcore.dir/all] Error 2
[ 48%] Linking CXX static library libmuleappgui.a
[ 48%] Built target muleappgui
make: *** [Makefile:136: all] Error 2</pre>

amule-daemon
<pre>[ 49%] Building CXX object src/CMakeFiles/muleappcore.dir/FileAutoClose.cpp.o
[ 50%] Building CXX object src/CMakeFiles/muleappcore.dir/PlatformSpecific.cpp.o
[ 51%] Building CXX object src/CMakeFiles/muleappcore.dir/RandomFunctions.cpp.o
[ 51%] Building CXX object src/CMakeFiles/muleappcore.dir/RC4Encrypt.cpp.o
[ 52%] Building CXX object src/CMakeFiles/muleappcore.dir/StateMachine.cpp.o
[ 52%] Building CXX object src/CMakeFiles/muleappcore.dir/TerminationProcessAmuleweb.cpp.o
[ 53%] Building CXX object src/CMakeFiles/muleappcore.dir/ThreadScheduler.cpp.o
[ 54%] Building CXX object src/CMakeFiles/muleappcore.dir/UPnPBase.cpp.o
/build/source/src/UPnPBase.cpp: In constructor &#x27;CUPnPControlPoint::CUPnPControlPoint(short unsigned int)&#x27;:
/build/source/src/UPnPBase.cpp:845:17: error: invalid &#x27;static_cast&#x27; from type &#x27;int (*)(Upnp_EventType_e, const void*, void*)&#x27; to type &#x27;Upnp_FunPtr&#x27; {aka &#x27;int (*)(Upnp_EventType_e, void*, void*)&#x27;}
  845 |                 static_cast&lt;Upnp_FunPtr&gt;(&amp;CUPnPControlPoint::Callback),
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 55%] Linking CXX static library libec.a
[ 55%] Built target ec
make[2]: *** [src/CMakeFiles/muleappcore.dir/build.make:345: src/CMakeFiles/muleappcore.dir/UPnPBase.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:532: src/CMakeFiles/muleappcore.dir/all] Error 2
[ 55%] Linking CXX static library libmulesocket.a
[ 55%] Built target mulesocket
make: *** [Makefile:136: all] Error 2</pre>

amule-gui
<pre>[ 54%] Building CXX object src/CMakeFiles/muleappcore.dir/RC4Encrypt.cpp.o
[ 54%] Linking CXX static library libmulecommon.a
[ 54%] Built target mulecommon
[ 54%] Building CXX object src/CMakeFiles/muleappcore.dir/StateMachine.cpp.o
[ 55%] Building CXX object src/CMakeFiles/muleappcore.dir/TerminationProcessAmuleweb.cpp.o
[ 56%] Building CXX object src/CMakeFiles/muleappcore.dir/ThreadScheduler.cpp.o
[ 56%] Building CXX object src/CMakeFiles/muleappcore.dir/UPnPBase.cpp.o
[ 57%] Linking CXX static library libec.a
[ 57%] Built target ec
/build/source/src/UPnPBase.cpp: In constructor &#x27;CUPnPControlPoint::CUPnPControlPoint(short unsigned int)&#x27;:
/build/source/src/UPnPBase.cpp:845:17: error: invalid &#x27;static_cast&#x27; from type &#x27;int (*)(Upnp_EventType_e, const void*, void*)&#x27; to type &#x27;Upnp_FunPtr&#x27; {aka &#x27;int (*)(Upnp_EventType_e, void*, void*)&#x27;}
  845 |                 static_cast&lt;Upnp_FunPtr&gt;(&amp;CUPnPControlPoint::Callback),
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [src/CMakeFiles/muleappcore.dir/build.make:345: src/CMakeFiles/muleappcore.dir/UPnPBase.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:558: src/CMakeFiles/muleappcore.dir/all] Error 2
[ 58%] Linking CXX static library libmulesocket.a
[ 58%] Built target mulesocket
[ 59%] Linking CXX static library libmuleappgui.a
[ 59%] Built target muleappgui
make: *** [Makefile:136: all] Error 2</pre>

amule-web
<pre>[ 72%] Building CXX object src/webserver/src/CMakeFiles/amuleweb.dir/__/__/OtherFunctions.cpp.o
[ 72%] Building CXX object src/webserver/src/CMakeFiles/amuleweb.dir/__/__/ExternalConnector.cpp.o
[ 75%] Building CXX object src/webserver/src/CMakeFiles/amuleweb.dir/__/__/LoggerConsole.cpp.o
[ 77%] Building CXX object src/webserver/src/CMakeFiles/amuleweb.dir/__/__/NetworkFunctions.cpp.o
[ 80%] Building C object src/webserver/src/CMakeFiles/amuleweb.dir/php_parser.c.o
[ 82%] Building CXX object src/webserver/src/CMakeFiles/amuleweb.dir/__/__/UPnPBase.cpp.o
[ 85%] Building CXX object src/webserver/src/CMakeFiles/amuleweb.dir/php_core_lib.cpp.o
[ 87%] Building C object src/webserver/src/CMakeFiles/amuleweb.dir/php_lexer.c.o
[ 90%] Building CXX object src/webserver/src/CMakeFiles/amuleweb.dir/WebInterface.cpp.o
[ 92%] Building CXX object src/webserver/src/CMakeFiles/amuleweb.dir/php_syntree.cpp.o
[ 95%] Building CXX object src/webserver/src/CMakeFiles/amuleweb.dir/WebServer.cpp.o
[ 97%] Building CXX object src/webserver/src/CMakeFiles/amuleweb.dir/WebSocket.cpp.o
/build/source/src/UPnPBase.cpp: In constructor &#x27;CUPnPControlPoint::CUPnPControlPoint(short unsigned int)&#x27;:
/build/source/src/UPnPBase.cpp:845:17: error: invalid &#x27;static_cast&#x27; from type &#x27;int (*)(Upnp_EventType_e, const void*, void*)&#x27; to type &#x27;Upnp_FunPtr&#x27; {aka &#x27;int (*)(Upnp_EventType_e, void*, void*)&#x27;}
  845 |                 static_cast&lt;Upnp_FunPtr&gt;(&amp;CUPnPControlPoint::Callback),
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [src/webserver/src/CMakeFiles/amuleweb.dir/build.make:149: src/webserver/src/CMakeFiles/amuleweb.dir/__/__/UPnPBase.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:464: src/webserver/src/CMakeFiles/amuleweb.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

gmrender-resurrect
<pre>      |         ~~~~~~~~~~~~^~~
In file included from upnp_service.h:29,
                 from upnp_device.c:50:
upnp_device.c:393:22: note: &#x27;event_handler&#x27; declared here
  393 | static UPNP_CALLBACK(event_handler, EventType, event, userdata)
      |                      ^~~~~~~~~~~~~
upnp_compat.h:56:54: note: in definition of macro &#x27;UPNP_CALLBACK&#x27;
   56 | #define UPNP_CALLBACK(NAME, TYPE, EVENT, COOKIE) int NAME(Upnp_EventType TYPE, const void* EVENT, void* COOKIE)
      |                                                      ^~~~
In file included from /nix/store/d5rwn2g340j5vpsw92q1krm2pfikadhr-libupnp-1.18.5-dev/include/upnp/upnp.h:499:
/nix/store/d5rwn2g340j5vpsw92q1krm2pfikadhr-libupnp-1.18.5-dev/include/upnp/Callback.h:145:15: note: &#x27;Upnp_FunPtr&#x27; declared here
  145 | typedef int (*Upnp_FunPtr)(
      |               ^~~~~~~~~~~
make[3]: *** [Makefile:418: upnp_device.o] Error 1
make[3]: Leaving directory &#x27;/build/source/src&#x27;
make[2]: *** [Makefile:305: all] Error 2
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:373: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:314: all] Error 2</pre>

libvlc
<pre>services_discovery/upnp.cpp:1055:17: warning: this statement may fall through [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-fallthrough-Wimplicit-fallthrough=8;;]
 1055 |                 if (!p_item) {
      |                 ^~
services_discovery/upnp.cpp:1059:13: note: here
 1059 |             case ItemDescriptionHolder::VIDEO:
      |             ^~~~
services_discovery/upnp.cpp: At global scope:
services_discovery/upnp.cpp:1599:14: warning: &#x27;char* getIpv4ForMulticast()&#x27; defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-function-Wunused-function8;;]
 1599 | static char *getIpv4ForMulticast()
      |              ^~~~~~~~~~~~~~~~~~~
make[4]: *** [Makefile:26805: services_discovery/libupnp_plugin_la-upnp.lo] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: Leaving directory &#x27;/build/source/modules&#x27;
make[3]: *** [Makefile:28372: all-recursive] Error 1
make[3]: Leaving directory &#x27;/build/source/modules&#x27;
make[2]: *** [Makefile:12986: all] Error 2
make[2]: Leaving directory &#x27;/build/source/modules&#x27;
make[1]: *** [Makefile:1577: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:1464: all] Error 2</pre>

minitube
<pre>                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qabstracttextdocumentlayout.h:9,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/QtGui:6,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtWidgets/QtWidgetsDepends:4,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtWidgets/QtWidgets:3,
                 from src/subscriptionimportview.h:4,
                 from src/subscriptionimportview.cpp:1:
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
src/subscriptionimportview.cpp: In member function &#x27;virtual void SubscriptionImportView::showEvent(QShowEvent*)&#x27;:
src/subscriptionimportview.cpp:100:52: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  100 | void SubscriptionImportView::showEvent(QShowEvent *event) {}
      |                                        ~~~~~~~~~~~~^~~~~</pre>

vlc
<pre>      |         ^~~~~~~~~~~~~~~
stream_out/transcode/transcode.c: In function &#x27;Open&#x27;:
&lt;command-line&gt;: note: this is the location of the previous definition
stream_out/transcode/transcode.c:274:23: warning: initializer-string for array of &#x27;char&#x27; truncates NUL terminator but destination lacks &#x27;nonstring&#x27; attribute (6 chars into 5 available) [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unterminated-string-initialization-Wunterminated-string-initialization8;;]
  274 |         char fcc[5] = &quot;    \0&quot;;
      |                       ^~~~~~~~
stream_out/transcode/transcode.c:329:23: warning: initializer-string for array of &#x27;char&#x27; truncates NUL terminator but destination lacks &#x27;nonstring&#x27; attribute (6 chars into 5 available) [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unterminated-string-initialization-Wunterminated-string-initialization8;;]
  329 |         char fcc[5] = &quot;    \0&quot;;
      |                       ^~~~~~~~
stream_out/transcode/transcode.c:399:23: warning: initializer-string for array of &#x27;char&#x27; truncates NUL terminator but destination lacks &#x27;nonstring&#x27; attribute (6 chars into 5 available) [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unterminated-string-initialization-Wunterminated-string-initialization8;;]
  399 |         char fcc[5] = &quot;    \0&quot;;
      |                       ^~~~~~~~
make[4]: Leaving directory &#x27;/build/source/modules&#x27;
make[3]: *** [Makefile:28372: all-recursive] Error 1
make[3]: Leaving directory &#x27;/build/source/modules&#x27;
make[2]: *** [Makefile:12986: all] Error 2
make[2]: Leaving directory &#x27;/build/source/modules&#x27;
make[1]: *** [Makefile:1577: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:1464: all] Error 2</pre>
