From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm doesn't show a session chooser
Date: Sun, 21 Jan 2018 17:26:14 +0000
Message-ID: <34101.c359264871@nixpkgs.nixlore.dev>
In-Reply-To: <34101@nixpkgs.nixlore.dev>
References: <34101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34101#issuecomment-359264871
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment is defnitely read, I patched gdm to print it and it does:

Without your activation script
```
Jan 21 16:59:10 nixos gdm[757]: GdmManager: trying to open reauthentication channel for user j
Jan 21 16:59:10 nixos gdm[757]: GdmSession: starting conversation gdm-password
Jan 21 16:59:10 nixos gdm[757]: GdmSessionWorkerJob: Starting worker...
Jan 21 16:59:10 nixos gdm[757]: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-password] /nix/store/vqj7zc9pmigaaigdz1h9b2q17xm4bbij-gdm-3.26.2.1/libexec/gdm-session-worker
Jan 21 16:59:10 nixos gdm[757]: GdmSessionWorkerJob: : SessionWorkerJob on pid 1064
Jan 21 16:59:10 nixos gdm-password][1064]: Enabling debugging
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: connecting to address: unix:abstract=/tmp/dbus-2e6iaMcO
Jan 21 16:59:10 nixos gdm[757]: GdmDBusServer: new connection 0x20fe880
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Handling new connection from worker
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Authenticating new connection
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: calling 'ListCachedUsers'
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: Failed to identify the current session: No data available
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: seat unloaded, so trying to set loaded property
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: Listing cached users, so not setting loaded property
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: Listing cached users, so not setting loaded property
Jan 21 16:59:10 nixos gdm[757]: GdmSession: worker connection is 0x20fe880
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Emitting conversation-started signal
Jan 21 16:59:10 nixos gdm[757]: GdmManager: session conversation started for service gdm-password
Jan 21 16:59:10 nixos gdm[757]: GdmSession: getting session command for file 'gnome.desktop'
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: ListCachedUsers finished, will set loaded property after list is fully loaded
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: tracking new user with object path /org/freedesktop/Accounts/User1000
Jan 21 16:59:10 nixos gdm[757]: GdmSession: File 'gnome.desktop' not found: Valid key file could not be found in search dirs
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 16:59:10 nixos gdm[757]: GdmSession: getting session command for file 'plasma5.desktop'
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: unrefing manager owned by finished ListCachedUsers call
Jan 21 16:59:10 nixos gdm[757]: GdmSession: getting session command for file 'gnome3.desktop'
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: user j is now loaded
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: user j was not yet known, adding it
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: tracking user 'j'
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: not yet loaded, so not emitting user-added signal
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: no pending users, trying to set loaded property
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: Seat wouldn't load, so giving up on it and setting loaded property
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: sending user-changed signal for user j
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: sent user-changed signal for user j
Jan 21 16:59:10 nixos gdm-password][1064]: AccountsService: ActUserManager: updating user j
Jan 21 16:59:10 nixos gdm[757]: GdmSession: getting session command for file 'xterm.desktop'
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 16:59:10 nixos gdm[757]: GdmSession: checking if file 'gnome3.desktop' is wayland session: no
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Setting user: 'j'
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Beginning initialization
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Conversation started
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionSettings: saved session is
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: Saved session is
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionSettings: saved language is
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: Saved language is
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: initializing PAM; service=gdm-password username=j seat=seat0
Jan 21 16:59:10 nixos gdm[757]: GdmSession: getting session command for file '.desktop'
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 16:59:10 nixos gdm[757]: GdmSession: File '.desktop' not found: Valid key file could not be found in search dirs
Jan 21 16:59:10 nixos gdm[757]: GdmSession: not using invalid .dmrc session:
Jan 21 16:59:10 nixos gdm[757]: GdmSession: getting session command for file 'gnome3.desktop'
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 16:59:10 nixos gdm[757]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 16:59:10 nixos gdm[757]: GdmSession: checking if file 'gnome3.desktop' is wayland session: no
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: state SETUP_COMPLETE
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: attempting to change state to AUTHENTICATED
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: authenticating user j
Jan 21 16:59:10 nixos gdm-password][1064]: gkr-pam: no password is available for user
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: 1 new messages received from PAM
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: username is 'j'
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: old-username='j' new-username='j'
Jan 21 16:59:10 nixos gdm-password][1064]: GdmSessionWorker: received pam message of type 1 with payload 'Password: '
```
With your activation script
```
Jan 21 17:10:32 nixos gdm[754]: GdmManager: trying to open reauthentication channel for user j
Jan 21 17:10:32 nixos gdm[754]: GdmSession: starting conversation gdm-password
Jan 21 17:10:32 nixos gdm[754]: GdmSessionWorkerJob: Starting worker...
Jan 21 17:10:32 nixos gdm[754]: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-password] /nix/store/vqj7zc9pmigaaigdz1h9b2q17xm4bbij-gdm-3.26.2.1/libexec/gdm-session-worker
Jan 21 17:10:32 nixos gdm[754]: GdmSessionWorkerJob: : SessionWorkerJob on pid 1058
Jan 21 17:10:32 nixos gdm-password][1058]: Enabling debugging
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: connecting to address: unix:abstract=/tmp/dbus-oN4SwXo2
Jan 21 17:10:32 nixos gdm[754]: GdmDBusServer: new connection 0x23cf880
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Handling new connection from worker
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Authenticating new connection
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: calling 'ListCachedUsers'
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: Failed to identify the current session: No data available
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: seat unloaded, so trying to set loaded property
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: Listing cached users, so not setting loaded property
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: Listing cached users, so not setting loaded property
Jan 21 17:10:32 nixos gdm[754]: GdmSession: worker connection is 0x23cf880
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Emitting conversation-started signal
Jan 21 17:10:32 nixos gdm[754]: GdmManager: session conversation started for service gdm-password
Jan 21 17:10:32 nixos gdm[754]: GdmSession: getting session command for file 'gnome.desktop'
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: ListCachedUsers finished, will set loaded property after list is fully loaded
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: tracking new user with object path /org/freedesktop/Accounts/User1000
Jan 21 17:10:32 nixos gdm[754]: GdmSession: File 'gnome.desktop' not found: Valid key file could not be found in search dirs
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 17:10:32 nixos gdm[754]: GdmSession: getting session command for file 'plasma5.desktop'
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 17:10:32 nixos gdm[754]: GdmSession: getting session command for file 'gnome3.desktop'
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 17:10:32 nixos gdm[754]: GdmSession: getting session command for file 'xterm.desktop'
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: unrefing manager owned by finished ListCachedUsers call
Jan 21 17:10:32 nixos gdm[754]: GdmSession: getting session command for file 'plasma5.desktop'
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 17:10:32 nixos gdm[754]: GdmSession: getting session command for file 'gnome3.desktop'
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: user j is now loaded
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: user j was not yet known, adding it
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: tracking user 'j'
Jan 21 17:10:32 nixos gdm[754]: GdmSession: getting session command for file 'xterm.desktop'
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: not yet loaded, so not emitting user-added signal
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: no pending users, trying to set loaded property
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: Seat wouldn't load, so giving up on it and setting loaded property
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: sending user-changed signal for user j
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: sent user-changed signal for user j
Jan 21 17:10:32 nixos gdm-password][1058]: AccountsService: ActUserManager: updating user j
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 17:10:32 nixos gdm[754]: GdmSession: checking if file 'gnome3.desktop' is wayland session: no
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Setting user: 'j'
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Beginning initialization
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Conversation started
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionSettings: saved session is
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: Saved session is
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionSettings: saved language is
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: Saved language is
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: initializing PAM; service=gdm-password username=j seat=seat0
Jan 21 17:10:32 nixos gdm[754]: GdmSession: getting session command for file '.desktop'
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 17:10:32 nixos gdm[754]: GdmSession: File '.desktop' not found: Valid key file could not be found in search dirs
Jan 21 17:10:32 nixos gdm[754]: GdmSession: not using invalid .dmrc session:
Jan 21 17:10:32 nixos gdm[754]: GdmSession: getting session command for file 'gnome3.desktop'
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 17:10:32 nixos gdm[754]: GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops
Jan 21 17:10:32 nixos gdm[754]: GdmSession: checking if file 'gnome3.desktop' is wayland session: no
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: state SETUP_COMPLETE
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: attempting to change state to AUTHENTICATED
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: authenticating user j
Jan 21 17:10:32 nixos gdm-password][1058]: gkr-pam: no password is available for user
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: 1 new messages received from PAM
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: username is 'j'
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: old-username='j' new-username='j'
Jan 21 17:10:32 nixos gdm-password][1058]: GdmSessionWorker: received pam message of type 1 with payload 'Password: '
```
The only difference seems to be a missing slash in the environment variable but adding it does not help:

With a trailing slash
```
GdmManager: trying to open reauthentication channel for user j
GdmSession: starting conversation gdm-password
GdmSessionWorkerJob: Starting worker...
GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-password] /nix/store/vqj7zc9pmigaaigdz1h9b2q17xm4bbij-gdm-3.26.2.1/libexec/gdm-session-worker
GdmSessionWorkerJob: : SessionWorkerJob on pid 1071
Enabling debugging
GdmSessionWorker: connecting to address: unix:abstract=/tmp/dbus-q6hR5s3C
GdmDBusServer: new connection 0x20b1880
GdmSession: Handling new connection from worker
GdmSession: Authenticating new connection
AccountsService: ActUserManager: calling 'ListCachedUsers'
AccountsService: Failed to identify the current session: No data available
AccountsService: ActUserManager: seat unloaded, so trying to set loaded property
AccountsService: ActUserManager: Listing cached users, so not setting loaded property
AccountsService: ActUserManager: Listing cached users, so not setting loaded property
GdmSession: worker connection is 0x20b1880
GdmSession: Emitting conversation-started signal
GdmManager: session conversation started for service gdm-password
GdmSession: getting session command for file 'gnome.desktop'
GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops/
AccountsService: ActUserManager: ListCachedUsers finished, will set loaded property after list is fully loaded
AccountsService: ActUserManager: tracking new user with object path /org/freedesktop/Accounts/User1000
GdmSession: File 'gnome.desktop' not found: Valid key file could not be found in search dirs
GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops/
GdmSession: getting session command for file 'plasma5.desktop'
GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops/
GdmSession: getting session command for file 'gnome3.desktop'
GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops/
AccountsService: ActUserManager: unrefing manager owned by finished ListCachedUsers call
AccountsService: ActUserManager: user j is now loaded
AccountsService: ActUserManager: user j was not yet known, adding it
AccountsService: ActUserManager: tracking user 'j'
AccountsService: ActUserManager: not yet loaded, so not emitting user-added signal
GdmSession: getting session command for file 'xterm.desktop'
GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops/
AccountsService: ActUserManager: no pending users, trying to set loaded property
AccountsService: ActUserManager: Seat wouldn't load, so giving up on it and setting loaded property
AccountsService: ActUserManager: sending user-changed signal for user j
AccountsService: ActUserManager: sent user-changed signal for user j
AccountsService: ActUserManager: updating user j
GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops/
GdmSession: checking if file 'gnome3.desktop' is wayland session: no
GdmSession: Setting user: 'j'
GdmSession: Beginning initialization
GdmSession: Conversation started
GdmSessionSettings: saved session is
GdmSessionWorker: Saved session is
GdmSessionSettings: saved language is
GdmSessionWorker: Saved language is
GdmSessionWorker: attempting to change state to SETUP_COMPLETE
GdmSessionWorker: initializing PAM; service=gdm-password username=j seat=seat0
GdmSession: getting session command for file '.desktop'
GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops/
GdmSession: File '.desktop' not found: Valid key file could not be found in search dirs
GdmSession: not using invalid .dmrc session:
GdmSession: getting session command for file 'gnome3.desktop'
GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops/
GdmSession: Content of GDM_SESSIONS_DIR: /nix/store/6wirfciqjs9ccl5wg48sd4j2r4xqq01k-desktops/
GdmSession: checking if file 'gnome3.desktop' is wayland session: no
GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
GdmSessionWorker: state SETUP_COMPLETE
GdmSessionWorker: attempting to change state to AUTHENTICATED
GdmSessionWorker: authenticating user j
gkr-pam: no password is available for user
GdmSessionWorker: 1 new messages received from PAM
GdmSessionWorker: username is 'j'
GdmSessionWorker: old-username='j' new-username='j'
GdmSessionWorker: received pam message of type 1 with payload 'Password: '
```
