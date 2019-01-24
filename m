From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pantheon.switchboard-plug-onlineaccounts is non-functional
Date: Thu, 24 Jan 2019 21:57:33 +0000
Message-ID: <54557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54557
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Issue Description
This means it's impossible for a user to connect to any online service within this plugin.
Major blocker for getting `pantheon-mail` packaged as it is reliant on this plugin for setup.

After trying to add service in the plug I see
```
** (.io.elementary.switchboard-wrapped_:23773): DEBUG: 15:17:33.587: WebDialog.vala:145: Found OAUTH Response : http://elementaryos.org/?token=@redacted@
** (.io.elementary.switchboard-wrapped_:23773): DEBUG: 15:17:33.769: ../libsignon-glib/signon-identity.c:725: 
** (.io.elementary.switchboard-wrapped_:23773): DEBUG: 15:17:33.777: ../libsignon-glib/signon-identity.c:529: identity_new_from_db_cb

** (.io.elementary.switchboard-wrapped_:23773): WARNING **: 15:17:33.777: identity_registered: GDBus.Error:com.google.code.AccountsSSO.gSingleSignOn.Error.PermissionDenied: Can not read identity
** (.io.elementary.switchboard-wrapped_:23773): DEBUG: 15:17:33.777: ../libsignon-glib/signon-identity.c:770: identity_store_info_ready_cb 770
** (.io.elementary.switchboard-wrapped_:23773): DEBUG: 15:17:33.777: ../libsignon-glib/signon-identity.c:777: IdentityError: GDBus.Error:com.google.code.AccountsSSO.gSingleSignOn.Error.PermissionDenied: Can not read identity
** (.io.elementary.switchboard-wrapped_:23773): DEBUG: 15:17:33.778: ../libsignon-glib/signon-identity.c:620: identity_session_object_destroyed_cb 620

** (.io.elementary.switchboard-wrapped_:23773): CRITICAL **: 15:17:33.778: Account.vala:103: GDBus.Error:com.google.code.AccountsSSO.gSingleSignOn.Error.PermissionDenied: Can not read identity
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54557
