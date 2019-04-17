From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome File manager doesn't work in 19.03
Date: Wed, 17 Apr 2019 13:38:54 +0000
Message-ID: <59772.c484093629@nixpkgs.nixlore.dev>
In-Reply-To: <59772@nixpkgs.nixlore.dev>
References: <59772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59772#issuecomment-484093629
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some logs:

```
Apr 17 15:37:37 t430s .tracker-store-[1480]: Cannot initialize database: error in view fts_view: no such table: main.nie:InformationElement_nie:keyword_TEMP (strerror of errno (not necessarily related): No such file or directory)
Apr 17 15:37:37 t430s systemd[9514]: tracker-store.service: Main process exited, code=exited, status=1/FAILURE
Apr 17 15:37:37 t430s systemd[9514]: tracker-store.service: Failed with result 'exit-code'.
Apr 17 15:37:37 t430s dbus-daemon[9521]: [session uid=1000 pid=9521] Activating via systemd: service name='org.freedesktop.Tracker1' unit='tracker-store.service' requested by ':1.150' (uid=1000 pid=909 comm="/nix/store/s3qq57f04xn1cjyca9bbn9gwcrxmaflm-gnome-")
Apr 17 15:37:38 t430s systemd[9514]: tracker-store.service: Service RestartSec=100ms expired, scheduling restart.
Apr 17 15:37:38 t430s systemd[9514]: tracker-store.service: Scheduled restart job, restart counter is at 4.
-- Subject: Automatic restarting of a unit has been scheduled
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Automatic restarting of the unit UNIT has been scheduled, as the result for
-- the configured Restart= setting for the unit.
Apr 17 15:37:38 t430s systemd[9514]: Stopped Tracker metadata database store and lookup manager.
-- Subject: Unit UNIT has finished shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished shutting down.
Apr 17 15:37:38 t430s systemd[9514]: Starting Tracker metadata database store and lookup manager...
-- Subject: Unit UNIT has begun start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has begun starting up.
Apr 17 15:37:38 t430s dbus-daemon[9521]: [session uid=1000 pid=9521] Successfully activated service 'org.freedesktop.Tracker1'
Apr 17 15:37:38 t430s systemd[9514]: Started Tracker metadata database store and lookup manager.
-- Subject: Unit UNIT has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished starting up.
-- 
-- The start-up result is RESULT.
Apr 17 15:37:38 t430s .tracker-store-[1485]: Cannot initialize database: error in view fts_view: no such table: main.nie:InformationElement_nie:keyword_TEMP (strerror of errno (not necessarily related): No such file or directory)
Apr 17 15:37:38 t430s systemd[9514]: tracker-store.service: Main process exited, code=exited, status=1/FAILURE
Apr 17 15:37:38 t430s systemd[9514]: tracker-store.service: Failed with result 'exit-code'.
Apr 17 15:37:38 t430s dleyna-renderer-service[1147]: Calling GetRenderers method
Apr 17 15:37:38 t430s dleyna-renderer-service[1147]: Client :1.150 lost
Apr 17 15:37:39 t430s systemd[9514]: tracker-store.service: Service RestartSec=100ms expired, scheduling restart.
Apr 17 15:37:39 t430s systemd[9514]: tracker-store.service: Scheduled restart job, restart counter is at 5.
-- Subject: Automatic restarting of a unit has been scheduled
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Automatic restarting of the unit UNIT has been scheduled, as the result for
-- the configured Restart= setting for the unit.
Apr 17 15:37:39 t430s systemd[9514]: Stopped Tracker metadata database store and lookup manager.
-- Subject: Unit UNIT has finished shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished shutting down.
Apr 17 15:37:39 t430s systemd[9514]: tracker-store.service: Start request repeated too quickly.
Apr 17 15:37:39 t430s systemd[9514]: tracker-store.service: Failed with result 'exit-code'.
Apr 17 15:37:39 t430s systemd[9514]: Failed to start Tracker metadata database store and lookup manager.
-- Subject: Unit UNIT has failed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has failed.
-- 
-- The result is RESULT.
Apr 17 15:37:39 t430s dleyna-renderer-service[1147]: dLeyna: Exit

```
