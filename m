From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: failed to run matrix-synapse tests
Date: Thu, 24 May 2018 17:21:04 +0000
Message-ID: <41038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41038
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I execute the tests I get trapped in a strange endless loop that I'm failing to debug, which is repeatedly trying to start the synapse service all over the place.

I have this problem for quite a while now, see e.g. #41036 , #39922, #39285

It seems like the script is trying to get the matrix-synapse service up forever, but fails to realize the service is already up. The synapse log messages in between show that synapse is actually running. `restart counter` slowly increases after some timeout, I guess, which makes the whole process take ages until it gives up.

I can reproduce this on my virtual servers as well as on real hardware, with synapse running and without, but found no one else so far who can reproduce. @GrahamcOfBorg has no issues. I have no idea what could cause this, sadly. :(

Snippet of one loop iteration:

```
[…]
server_postgres# [ 1036.015450] systemd[1]: Starting Synapse Matrix homeserver...
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1040.019706] synapse[738]: synapse.storage.event_push_actions: [None] Searching for stream ordering 1 month ago
server_sqlite# [ 1040.069995] synapse[738]: synapse.storage.event_push_actions: [None] Found stream ordering 1 month ago: it's 0
server_sqlite# [ 1040.097636] synapse[738]: synapse.storage.event_push_actions: [None] Searching for stream ordering 1 day ago
server_sqlite# [ 1040.133412] synapse[738]: synapse.storage.event_push_actions: [None] Found stream ordering 1 day ago: it's 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1040.787431] synapse[738]: synapse.handlers.presence: [] Performing _persist_unpersisted_changes. Persisting 0 unpersisted changes
server_sqlite# [ 1040.805846] synapse[738]: synapse.handlers.presence: [] Finished _persist_unpersisted_changes
server_sqlite# [ 1040.830466] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1040.852232] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1042.623694] synapse[738]: synapse.storage: [None] Calling _generate_user_daily_visits
server_sqlite# [ 1042.714606] synapse[738]: synapse.storage.TIME: [] Total database time: 2.073% {_find_stream_orderings_for_times(1): 1.514%, generate_user_daily_visits(1): 0.444%, update_cached_last_access_time(1): 0.090%} {}
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1045.847477] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1045.892926] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1050.822498] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1050.845697] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: exit status 0
server_sqlite# [ 1052.734240] synapse[738]: synapse.storage.TIME: [] Total database time: 0.082% {_update_client_ips_batch(2): 0.082%, update_user_directory_stream_pos(0): 0.000%, update_cached_last_access_time(0): 0.000%} {}
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1055.846723] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1055.867798] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1060.820435] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1060.838952] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: exit status 0
server_sqlite# [ 1062.729605] synapse[738]: synapse.storage.TIME: [] Total database time: 0.027% {_update_client_ips_batch(2): 0.027%, update_user_directory_stream_pos(0): 0.000%, update_cached_last_access_time(0): 0.000%} {}
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1065.819618] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1065.842841] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1070.838723] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1070.887859] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1072.735809] synapse[738]: synapse.storage.TIME: [] Total database time: 0.041% {_update_client_ips_batch(2): 0.041%, update_user_directory_stream_pos(0): 0.000%, update_cached_last_access_time(0): 0.000%} {}
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1075.807426] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1075.824505] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1080.813720] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1080.834503] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1082.721554] synapse[738]: synapse.storage.TIME: [] Total database time: 0.078% {_update_client_ips_batch(2): 0.078%, update_user_directory_stream_pos(0): 0.000%, update_cached_last_access_time(0): 0.000%} {}
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1085.850836] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1085.904921] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1090.797852] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1090.816604] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1092.726981] synapse[738]: synapse.storage.TIME: [] Total database time: 0.077% {_update_client_ips_batch(2): 0.077%, update_user_directory_stream_pos(0): 0.000%, update_cached_last_access_time(0): 0.000%} {}
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1095.805641] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1095.828238] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1100.808709] synapse[738]: synapse.handlers.presence: [] Performing _persist_unpersisted_changes. Persisting 0 unpersisted changes
server_sqlite# [ 1100.855940] synapse[738]: synapse.handlers.presence: [] Finished _persist_unpersisted_changes
server_sqlite# [ 1100.892616] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1100.914005] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1102.724667] synapse[738]: synapse.storage.TIME: [] Total database time: 0.086% {update_cached_last_access_time(1): 0.063%, _update_client_ips_batch(2): 0.023%, update_user_directory_stream_pos(0): 0.000%} {}
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1105.835894] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1105.864186] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1110.818986] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1110.853021] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1112.789518] synapse[738]: synapse.storage.TIME: [] Total database time: 0.050% {_update_client_ips_batch(2): 0.050%, update_user_directory_stream_pos(0): 0.000%, update_cached_last_access_time(0): 0.000%} {}
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1115.814575] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1115.837672] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1120.804552] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1120.822203] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_sqlite# [ 1122.727985] synapse[738]: synapse.storage.TIME: [] Total database time: 0.043% {_update_client_ips_batch(2): 0.043%, update_user_directory_stream_pos(0): 0.000%, update_cached_last_access_time(0): 0.000%} {}
server_postgres: exit status 0
server_postgres# [ 1123.661644] sudo[1568]:     root : TTY=unknown ; PWD=/var/lib/matrix-synapse ; USER=postgres ; COMMAND=/nix/store/gnj95a4hip3mrnnk9p14lx0h1di37a4k-postgresql-9.6.8/bin/createuser --login --no-createdb --no-createrole --encrypted matrix-synapse
server_postgres# [ 1123.828680] sudo[1568]: pam_unix(sudo:session): session opened for user postgres by (uid=0)
server_postgres# [ 1123.904753] matrix-synapse-pre-start[1517]: createuser: could not connect to database postgres: could not connect to server: No such file or directory
server_postgres# [ 1123.933783] matrix-synapse-pre-start[1517]:         Is the server running locally and accepting
server_postgres# [ 1123.944904] matrix-synapse-pre-start[1517]:         connections on Unix domain socket "/tmp/.s.PGSQL.5432"?
server_postgres# [ 1123.959608] sudo[1568]: pam_unix(sudo:session): session closed for user postgres
server_postgres# [ 1123.993224] systemd[1]: matrix-synapse.service: Control process exited, code=exited status=1
server_postgres# [ 1124.020703] systemd[1]: matrix-synapse.service: Failed with result 'exit-code'.
server_postgres# [ 1124.086258] systemd[1]: Failed to start Synapse Matrix homeserver.
server_postgres# [ 1124.284496] systemd[1]: matrix-synapse.service: Service hold-off time over, scheduling restart.
server_postgres# [ 1124.300282] systemd[1]: matrix-synapse.service: Scheduled restart job, restart counter is at 8.
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres# [ 1124.323244] systemd[1]: Stopped Synapse Matrix homeserver.
server_postgres# [ 1124.485864] systemd[1]: Starting Synapse Matrix homeserver...
server_sqlite# [ 1125.800734] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1125.818981] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
server_sqlite# [ 1130.800833] synapse[738]: synapse.handlers.typing: [] Checking for typing timeouts
server_sqlite# [ 1130.818547] synapse[738]: synapse.handlers.presence: [] Handling presence timeouts
server_postgres: running command: systemctl --no-pager show "matrix-synapse.service"
server_postgres: exit status 0
[…]
```

Maintainer: @corngood


### Steps to reproduce
```
cd nixpkgs/nixos/test
nix-build matrix-synapse.nix
```


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.132448.33682d9af4c (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.03, nixos-unstable-18.09pre139651.6db7f92cc2a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41038
