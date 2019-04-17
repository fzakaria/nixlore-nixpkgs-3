From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Documents & Books package is broken in 19.03
Date: Wed, 17 Apr 2019 21:37:29 +0000
Message-ID: <59797.c484270973@nixpkgs.nixlore.dev>
In-Reply-To: <59797@nixpkgs.nixlore.dev>
References: <59797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59797#issuecomment-484270973
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome Books is broken as well
```
Apr 17 23:36:10 t430s dbus-daemon[9521]: [session uid=1000 pid=9521] Successfully activated service 'org.gnome.Books'
Apr 17 23:36:11 t430s .tracker-store-[2108]: Cannot initialize database: error in view fts_view: no such table: main.nie:InformationElement_nie:keyword_TEMP (strerror of errno (not necessarily related): No such file or directory)
Apr 17 23:36:11 t430s systemd[9514]: tracker-store.service: Main process exited, code=exited, status=1/FAILURE
Apr 17 23:36:11 t430s systemd[9514]: tracker-store.service: Failed with result 'exit-code'.
Apr 17 23:36:11 t430s .nautilus-wrapp[17402]: Could not establish a connection to Tracker: Failed to load SPARQL backend: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Apr 17 23:36:11 t430s dbus-daemon[9521]: [session uid=1000 pid=9521] Activating via systemd: service name='org.freedesktop.Tracker1' unit='tracker-store.service' requested by ':1.408' (uid=1000 pid=2005 comm="/nix/store/s3qq57f04xn1cjyca9bbn9gwcrxmaflm-gnome-")
Apr 17 23:36:11 t430s .gnome-books-wr[2107]: JS ERROR: Unable to connect to the tracker database: Tracker.Error: Failed to load SPARQL backend: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
                                             vfunc_startup@resource:///org/gnome/Books/js/application.js:364:26
                                             wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                             main@resource:///org/gnome/Books/js/main.js:48:12
                                             run@resource:///org/gnome/gjs/modules/package.js:225:12
                                             @/nix/store/20p8aq1ccya0s50jsnl4w6np32abn68m-gnome-documents-3.30.0/bin/.gnome-books-wrapped:6:1
Apr 17 23:36:11 t430s .gnome-books-wr[2107]: JS ERROR: TypeError: Application.modeController is null
                                             _init@resource:///org/gnome/Books/js/notifications.js:189:9
                                             wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                             _Base.prototype._construct@resource:///org/gnome/gjs/modules/_legacy.js:18:5
                                             newClass@resource:///org/gnome/gjs/modules/_legacy.js:114:32
                                             _init@resource:///org/gnome/Books/js/notifications.js:345:38
                                             wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                             _createWindow@resource:///org/gnome/Books/js/application.js:420:31
                                             wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                             vfunc_activate@resource:///org/gnome/Books/js/application.js:475:13
                                             wrapper@resource:///org/gnome/gjs/modules/_legacy.js:82:22
                                             main@resource:///org/gnome/Books/js/main.js:48:12
                                             run@resource:///org/gnome/gjs/modules/package.js:225:12
                                             @/nix/store/20p8aq1ccya0s50jsnl4w6np32abn68m-gnome-documents-3.30.0/bin/.gnome-books-wrapped:6:1
Apr 17 23:36:11 t430s systemd[9514]: tracker-store.service: Service RestartSec=100ms expired, scheduling restart.
Apr 17 23:36:11 t430s systemd[9514]: tracker-store.service: Scheduled restart job, restart counter is at 3.
-- Subject: Automatic restarting of a unit has been scheduled
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Automatic restarting of the unit UNIT has been scheduled, as the result for
-- the configured Restart= setting for the unit.
Apr 17 23:36:11 t430s systemd[9514]: Stopped Tracker metadata database store and lookup manager.
-- Subject: Unit UNIT has finished shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished shutting down.
Apr 17 23:36:11 t430s systemd[9514]: Starting Tracker metadata database store and lookup manager...
-- Subject: Unit UNIT has begun start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has begun starting up.
Apr 17 23:36:11 t430s dbus-daemon[9521]: [session uid=1000 pid=9521] Successfully activated service 'org.freedesktop.Tracker1'
Apr 17 23:36:11 t430s systemd[9514]: Started Tracker metadata database store and lookup manager.
-- Subject: Unit UNIT has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished starting up.
-- 
-- The start-up result is RESULT.
Apr 17 23:36:12 t430s .tracker-store-[2124]: Cannot initialize database: error in view fts_view: no such table: main.nie:InformationElement_nie:keyword_TEMP (strerror of errno (not necessarily related): No such file or directory)
Apr 17 23:36:12 t430s systemd[9514]: tracker-store.service: Main process exited, code=exited, status=1/FAILURE
Apr 17 23:36:12 t430s systemd[9514]: tracker-store.service: Failed with result 'exit-code'.
Apr 17 23:36:12 t430s .gnome-photos-w[2005]: Unable to create PhotosTrackerQueue: Failed to load SPARQL backend: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Apr 17 23:36:12 t430s dbus-daemon[9521]: [session uid=1000 pid=9521] Successfully activated service 'org.gnome.Photos'
Apr 17 23:36:12 t430s dbus-daemon[9521]: [session uid=1000 pid=9521] Activating via systemd: service name='org.freedesktop.Tracker1' unit='tracker-store.service' requested by ':1.408' (uid=1000 pid=2005 comm="/nix/store/s3qq57f04xn1cjyca9bbn9gwcrxmaflm-gnome-")
Apr 17 23:36:12 t430s systemd[9514]: tracker-store.service: Service RestartSec=100ms expired, scheduling restart.
Apr 17 23:36:12 t430s systemd[9514]: tracker-store.service: Scheduled restart job, restart counter is at 4.
-- Subject: Automatic restarting of a unit has been scheduled
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Automatic restarting of the unit UNIT has been scheduled, as the result for
-- the configured Restart= setting for the unit.
Apr 17 23:36:12 t430s systemd[9514]: Stopped Tracker metadata database store and lookup manager.
-- Subject: Unit UNIT has finished shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished shutting down.
Apr 17 23:36:12 t430s systemd[9514]: Starting Tracker metadata database store and lookup manager...
-- Subject: Unit UNIT has begun start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has begun starting up.
Apr 17 23:36:12 t430s dbus-daemon[9521]: [session uid=1000 pid=9521] Successfully activated service 'org.freedesktop.Tracker1'
Apr 17 23:36:12 t430s systemd[9514]: Started Tracker metadata database store and lookup manager.
-- Subject: Unit UNIT has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished starting up.
-- 
-- The start-up result is RESULT.
Apr 17 23:36:13 t430s .tracker-store-[2131]: Cannot initialize database: error in view fts_view: no such table: main.nie:InformationElement_nie:keyword_TEMP (strerror of errno (not necessarily related): No such file or directory)
Apr 17 23:36:13 t430s systemd[9514]: tracker-store.service: Main process exited, code=exited, status=1/FAILURE
Apr 17 23:36:13 t430s systemd[9514]: tracker-store.service: Failed with result 'exit-code'.
Apr 17 23:36:13 t430s dbus-daemon[9521]: [session uid=1000 pid=9521] Activating service name='com.intel.dleyna-renderer' requested by ':1.408' (uid=1000 pid=2005 comm="/nix/store/s3qq57f04xn1cjyca9bbn9gwcrxmaflm-gnome-")
Apr 17 23:36:13 t430s dbus-daemon[9521]: [session uid=1000 pid=9521] Activating via systemd: service name='org.freedesktop.Tracker1' unit='tracker-store.service' requested by ':1.408' (uid=1000 pid=2005 comm="/nix/store/s3qq57f04xn1cjyca9bbn9gwcrxmaflm-gnome-")
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: dLeyna core version 0.6.0
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: dleyna-renderer-service version 0.6.0
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: Load file [(null)]
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: [General settings]
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: Never Quit: F
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: Connector Name: dbus
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: Port: 0
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: Push host port: 0
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: [Logging settings]
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: Log Type : 0
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: Log Level: 0x13
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: [Network filtering settings]
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: Enabled : F
Apr 17 23:36:13 t430s dleyna-renderer-service[2137]: Entries: (null)
Apr 17 23:36:13 t430s dbus-daemon[9521]: [session uid=1000 pid=9521] Successfully activated service 'com.intel.dleyna-renderer'
Apr 17 23:36:13 t430s systemd[9514]: tracker-store.service: Service RestartSec=100ms expired, scheduling restart.
Apr 17 23:36:13 t430s systemd[9514]: tracker-store.service: Scheduled restart job, restart counter is at 5.
-- Subject: Automatic restarting of a unit has been scheduled
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Automatic restarting of the unit UNIT has been scheduled, as the result for
-- the configured Restart= setting for the unit.
Apr 17 23:36:13 t430s systemd[9514]: Stopped Tracker metadata database store and lookup manager.
-- Subject: Unit UNIT has finished shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished shutting down.
Apr 17 23:36:13 t430s systemd[9514]: tracker-store.service: Start request repeated too quickly.
Apr 17 23:36:13 t430s systemd[9514]: tracker-store.service: Failed with result 'exit-code'.
Apr 17 23:36:13 t430s systemd[9514]: Failed to start Tracker metadata database store and lookup manager.
-- Subject: Unit UNIT has failed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has failed.
-- 
-- The result is RESULT.

```

Edit: Gnome Music doesn't work either

I suspect it is the same issue as #59788 

but could be something else
