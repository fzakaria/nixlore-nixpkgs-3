From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromiumWrapper fails to build
Date: Thu, 28 Aug 2014 21:57:02 +0000
Message-ID: <3839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3839
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[5309/14817] CXX obj/media/cast/transport/cast_base.cast_transport_config.o
FAILED: c++ -MMD -MF obj/media/cast/logging/cast_base.encoding_event_subscriber.o.d -DV8_DEPRECATION_WARNINGS -DBLINK_SCALE_FILTERS_AT_RECORD_TIME -D_FILE_OFFSET_BITS=64 -DDISABLE_NACL -DCHROMIUM_BUILD -DTOOLKIT_VIEWS=1 -DUI_COMPOSITOR_IMAGE_TRANSPORT -DUSE_AURA=1 -DUSE_ASH=1 -DUSE_CAIRO=1 -DUSE_GLIB=1 -DUSE_DEFAULT_RENDER_THEME=1 -DUSE_LIBJPEG_TURBO=1 -DUSE_X11=1 -DUSE_CLIPBOARD_AURAX11=1 -DENABLE_ONE_CLICK_SIGNIN -DENABLE_PRE_SYNC_BACKUP -DUSE_XI2_MT=2 -DENABLE_REMOTING=1 -DENABLE_WEBRTC=1 -DUSE_PROPRIETARY_CODECS -DENABLE_PEPPER_CDMS -DENABLE_CONFIGURATION_POLICY -DENABLE_NOTIFICATIONS -DUSE_UDEV -DENABLE_EGLIMAGE=1 -DENABLE_TASK_MANAGER=1 -DENABLE_EXTENSIONS=1 -DENABLE_PLUGINS=1 -DENABLE_SESSION_SERVICE=1 -DENABLE_THEMES=1 -DENABLE_AUTOFILL_DIALOG=1 -DENABLE_BACKGROUND=1 -DENABLE_GOOGLE_NOW=1 -DCLD_VERSION=2 -DENABLE_FULL_PRINTING=1 -DENABLE_PRINTING=1 -DENABLE_SPELLCHECK=1 -DENABLE_CAPTIVE_PORTAL_DETECTION=1 -DENABLE_APP_LIST=1 -DENABLE_SETTINGS_APP=1 -DENABLE_MANAGED_USERS=1 -DENABLE_MDNS=1 -DENABLE_SERVICE_DISCOVERY=1 -DUSE_SYSTEM_PROTOBUF -DGOOGLE_PROTOBUF_NO_RTTI -DGOOGLE_PROTOBUF_NO_STATIC_INITIALIZER -DUSE_NSS=1 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -DNDEBUG -DNVALGRIND -DDYNAMIC_ANNOTATIONS_ENABLED=0 -D_FORTIFY_SOURCE=2 -Igen/shim_headers/libevent/target -Igen -I/tmp/nix-build-chromium-37.0.2062.94.drv-0/chromium-source-37.0.2062.94 -Igen/protoc_out -I/tmp/nix-build-chromium-37.0.2062.94.drv-0/chromium-source-37.0.2062.94 -I../.. -fno-stack-protector --param=ssp-buffer-size=4  -pthread -fno-exceptions -fno-strict-aliasing -Wall -Wno-unused-parameter -Wno-missing-field-initializers -fvisibility=hidden -pipe -fPIC -Wno-unused-local-typedefs -pthread -I/nix/store/sad3gqz3j4b5dfb9ad0nyh6vnb2sjnb3-protobuf-2.6.0/include -pthread -I/nix/store/4ak8z940s5alv3pzcfcjkpa2ka6pafm4-glib-2.40.0/include/glib-2.0 -I/nix/store/4ak8z940s5alv3pzcfcjkpa2ka6pafm4-glib-2.40.0/lib/glib-2.0/include -m64 -march=x86-64 -O2 -fno-ident -fdata-sections -ffunction-sections -funwind-tables -fno-rtti -fno-threadsafe-statics -fvisibility-inlines-hidden -Wsign-compare  -c ../../media/cast/logging/encoding_event_subscriber.cc -o obj/media/cast/logging/cast_base.encoding_event_subscriber.o
../../media/cast/logging/encoding_event_subscriber.cc: In member function 'void media::cast::EncodingEventSubscriber::GetEventsAndReset(media::cast::proto::LogMetadata*, media::cast::FrameEventList*, media::cast::PacketEventList*)':
../../media/cast/logging/encoding_event_subscriber.cc:203:3: error: 'sort' is not a member of 'std'
   std::sort(frame_event_storage_.begin(), frame_event_storage_.end(),
   ^
../../media/cast/logging/encoding_event_subscriber.cc:205:3: error: 'sort' is not a member of 'std'
   std::sort(packet_event_storage_.begin(), packet_event_storage_.end(),
   ^
ninja: build stopped: subcommand failed.
```

note: Built with --cores 8

EDIT: Tested with --cores 1, it fails here too

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3839
