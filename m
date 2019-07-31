From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox fails to open a file dialog
Date: Wed, 31 Jul 2019 15:32:00 +0000
Message-ID: <65669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65669
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Console output:
```
(firefox:7104): Gtk-WARNING **: 18:25:52.112: Can't open portal file chooser: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.FileChooser” on object at path /org/freedesktop/portal/desktop
```
Also, it throws other errors in console:
```
Extension error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/formautofill@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND) resource://gre/modules/Extension.jsm:466 :: readJSON/</<@resource://gre/modules/Extension.jsm:466:18
onStopRequest@resource://gre/modules/NetUtil.jsm:123:17

1564586726944	addons.xpi	WARN	Exception running bootstrap method startup on formautofill@mozilla.org: Error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/formautofill@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND)(resource://gre/modules/Extension.jsm:466:18) JS Stack trace: readJSON/</<@Extension.jsm:466:18
onStopRequest@NetUtil.jsm:123:17
Extension error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/fxmonitor@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND) resource://gre/modules/Extension.jsm:466 :: readJSON/</<@resource://gre/modules/Extension.jsm:466:18
onStopRequest@resource://gre/modules/NetUtil.jsm:123:17

1564586726950	addons.xpi	WARN	Exception running bootstrap method startup on fxmonitor@mozilla.org: Error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/fxmonitor@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND)(resource://gre/modules/Extension.jsm:466:18) JS Stack trace: readJSON/</<@Extension.jsm:466:18
onStopRequest@NetUtil.jsm:123:17
Extension error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/screenshots@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND) resource://gre/modules/Extension.jsm:466 :: readJSON/</<@resource://gre/modules/Extension.jsm:466:18
onStopRequest@resource://gre/modules/NetUtil.jsm:123:17

1564586726956	addons.xpi	WARN	Exception running bootstrap method startup on screenshots@mozilla.org: Error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/screenshots@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND)(resource://gre/modules/Extension.jsm:466:18) JS Stack trace: readJSON/</<@Extension.jsm:466:18
onStopRequest@NetUtil.jsm:123:17
Extension error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/webcompat-reporter@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND) resource://gre/modules/Extension.jsm:466 :: readJSON/</<@resource://gre/modules/Extension.jsm:466:18
onStopRequest@resource://gre/modules/NetUtil.jsm:123:17

1564586726958	addons.xpi	WARN	Exception running bootstrap method startup on webcompat-reporter@mozilla.org: Error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/webcompat-reporter@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND)(resource://gre/modules/Extension.jsm:466:18) JS Stack trace: readJSON/</<@Extension.jsm:466:18
onStopRequest@NetUtil.jsm:123:17
Extension error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/webcompat@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND) resource://gre/modules/Extension.jsm:466 :: readJSON/</<@resource://gre/modules/Extension.jsm:466:18
onStopRequest@resource://gre/modules/NetUtil.jsm:123:17

1564586726963	addons.xpi	WARN	Exception running bootstrap method startup on webcompat@mozilla.org: Error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/webcompat@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND)(resource://gre/modules/Extension.jsm:466:18) JS Stack trace: readJSON/</<@Extension.jsm:466:18
onStopRequest@NetUtil.jsm:123:17
JavaScript warning: moz-extension://3dcb63c1-fa8f-4ce6-b168-5be595710131/content_scripts/injected.js, line 7: unreachable code after return statement
JavaScript warning: moz-extension://218512a3-f8d3-4499-9cec-aec976cadbf7/js/omega_target.min.js, line 4906: unreachable code after return statement
JavaScript warning: moz-extension://218512a3-f8d3-4499-9cec-aec976cadbf7/js/omega_target.min.js, line 4906: unreachable code after return statement
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65669
