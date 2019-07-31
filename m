From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox tries to set itself as a default browser on every run
Date: Wed, 31 Jul 2019 17:45:40 +0000
Message-ID: <65679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65679
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox is run with `GTK_USE_PORTAL=0`.

Console output:
```
Extension error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/formautofill@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND) resource://gre/modules/Extension.jsm:466 :: readJSON/</<@resource://gre/modules/Extension.jsm:466:18
onStopRequest@resource://gre/modules/NetUtil.jsm:123:17

1564594967521	addons.xpi	WARN	Exception running bootstrap method startup on formautofill@mozilla.org: Error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/formautofill@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND)(resource://gre/modules/Extension.jsm:466:18) JS Stack trace: readJSON/</<@Extension.jsm:466:18
onStopRequest@NetUtil.jsm:123:17
Extension error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/fxmonitor@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND) resource://gre/modules/Extension.jsm:466 :: readJSON/</<@resource://gre/modules/Extension.jsm:466:18
onStopRequest@resource://gre/modules/NetUtil.jsm:123:17

1564594967524	addons.xpi	WARN	Exception running bootstrap method startup on fxmonitor@mozilla.org: Error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/fxmonitor@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND)(resource://gre/modules/Extension.jsm:466:18) JS Stack trace: readJSON/</<@Extension.jsm:466:18
onStopRequest@NetUtil.jsm:123:17
Extension error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/screenshots@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND) resource://gre/modules/Extension.jsm:466 :: readJSON/</<@resource://gre/modules/Extension.jsm:466:18
onStopRequest@resource://gre/modules/NetUtil.jsm:123:17

1564594967527	addons.xpi	WARN	Exception running bootstrap method startup on screenshots@mozilla.org: Error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/screenshots@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND)(resource://gre/modules/Extension.jsm:466:18) JS Stack trace: readJSON/</<@Extension.jsm:466:18
onStopRequest@NetUtil.jsm:123:17
Extension error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/webcompat-reporter@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND) resource://gre/modules/Extension.jsm:466 :: readJSON/</<@resource://gre/modules/Extension.jsm:466:18
onStopRequest@resource://gre/modules/NetUtil.jsm:123:17

1564594967529	addons.xpi	WARN	Exception running bootstrap method startup on webcompat-reporter@mozilla.org: Error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/webcompat-reporter@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND)(resource://gre/modules/Extension.jsm:466:18) JS Stack trace: readJSON/</<@Extension.jsm:466:18
onStopRequest@NetUtil.jsm:123:17
Extension error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/webcompat@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND) resource://gre/modules/Extension.jsm:466 :: readJSON/</<@resource://gre/modules/Extension.jsm:466:18
onStopRequest@resource://gre/modules/NetUtil.jsm:123:17

1564594967531	addons.xpi	WARN	Exception running bootstrap method startup on webcompat@mozilla.org: Error: Error while loading 'jar:file:///nix/store/wflrb79xhkl5gx7sxm9si3bpf48k0dbq-firefox-unwrapped-67.0/lib/firefox/browser/features/webcompat@mozilla.org.xpi!/manifest.json' (NS_ERROR_FILE_NOT_FOUND)(resource://gre/modules/Extension.jsm:466:18) JS Stack trace: readJSON/</<@Extension.jsm:466:18
onStopRequest@NetUtil.jsm:123:17
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65679
