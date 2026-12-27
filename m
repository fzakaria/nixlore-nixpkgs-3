From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dux-shell: patch security fixes from 2.2.0
Date: Sun, 27 Dec 2026 15:09:22 +0000
Message-ID: <608090.patch.ad45da2a3ca3@nixpkgs.nixlore.dev>
In-Reply-To: <608090@nixpkgs.nixlore.dev>
References: <608090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608090/commits/ad45da2a3ca381362faec1bc55aa4998341068c7
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport fixes for GHSA-4fq9-8r29-r9cp, GHSA-wwpw-hhm8-gx5q and GHSA-h62f-9474-xc9q from the advisories and upstream commits.

2.2.0 also adds the new dux-qt-runtime dependency, not present in release-26.11, so apply the fixes on 2.1.2 instead.
---
 ...elete-cached-images-dms-saved-itself.patch | 126 ++++++++
 ...ze-markup-with-an-allowlist-and-open.patch | 274 ++++++++++++++++++
 ...-event-descriptions-before-rendering.patch |  56 ++++
 ...-and-third-party-warning-for-install.patch |  95 ++++++
 ...-links-that-escape-the-config-dir-on.patch | 221 ++++++++++++++
 .../0006-themes-reject-unsafe-theme-ids.patch | 173 +++++++++++
 pkgs/by-name/du/dux-shell/package.nix         |  23 +-
 7 files changed, 966 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/du/dux-shell/0001-notifications-only-delete-cached-images-dms-saved-itself.patch
 create mode 100644 pkgs/by-name/du/dux-shell/0002-notifications-sanitize-markup-with-an-allowlist-and-open.patch
 create mode 100644 pkgs/by-name/du/dux-shell/0003-calendar-sanitize-event-descriptions-before-rendering.patch
 create mode 100644 pkgs/by-name/du/dux-shell/0004-plugins-show-source-and-third-party-warning-for-install.patch
 create mode 100644 pkgs/by-name/du/dux-shell/0005-backup-refuse-archive-links-that-escape-the-config-dir-on.patch
 create mode 100644 pkgs/by-name/du/dux-shell/0006-themes-reject-unsafe-theme-ids.patch

diff --git a/pkgs/by-name/du/dux-shell/0001-notifications-only-delete-cached-images-dms-saved-itself.patch b/pkgs/by-name/du/dux-shell/0001-notifications-only-delete-cached-images-dms-saved-itself.patch
new file mode 100644
index 000000000000..eb0d5cf55269
--- /dev/null
+++ b/pkgs/by-name/du/dux-shell/0001-notifications-only-delete-cached-images-dms-saved-itself.patch
@@ -0,0 +1,126 @@
+From 8f3f91d98f4224885745f31ac837acd588d0a600 Mon Sep 17 00:00:00 2001
+From: Dayan <dayancorvo@gmail.com>
+Date: Tue, 8 Dec 2026 04:22:45 -0300
+Subject: [PATCH 1/4] notifications: only delete cached images dms saved itself
+
+---
+ quickshell/Common/NotificationImageCache.js   | 28 +++++++++++++++++
+ quickshell/Services/NotificationService.qml   | 16 +++-------
+ .../tests/notification-image-cache.test.mjs   | 31 +++++++++++++++++++
+ 3 files changed, 63 insertions(+), 12 deletions(-)
+ create mode 100644 quickshell/Common/NotificationImageCache.js
+ create mode 100644 quickshell/tests/notification-image-cache.test.mjs
+
+diff --git a/quickshell/Common/NotificationImageCache.js b/quickshell/Common/NotificationImageCache.js
+new file mode 100644
+index 0000000..2d6a652
+--- /dev/null
++++ b/quickshell/Common/NotificationImageCache.js
+@@ -0,0 +1,28 @@
++.pragma library
++
++// Matches the names NotificationService.getImageCachePath gives saved notification images.
++const cachedNamePattern = /^notif_\d+_\d+\.png$/;
++
++// Filesystem path of an image DMS saved into cacheDir, or "" for any other URL, so a
++// sender-supplied image path can never name a file outside the cache for deletion.
++function cachedImagePath(imageUrl, cacheDir) {
++    if (typeof imageUrl !== "string" || !cacheDir || !imageUrl.startsWith("file://"))
++        return "";
++    const path = imageUrl.slice("file://".length);
++    const prefix = cacheDir + "/";
++    if (!path.startsWith(prefix) || !cachedNamePattern.test(path.slice(prefix.length)))
++        return "";
++    return path;
++}
++
++// Image URL to keep in history. Only a copy DMS saved itself may point into the cache, so
++// removing a history entry never deletes a file the sender chose.
++function historyImage(persistedImagePath, imageUrl, cacheDir) {
++    if (persistedImagePath)
++        return cachedImagePath("file://" + persistedImagePath, cacheDir) ? "file://" + persistedImagePath : "";
++    if (!imageUrl || imageUrl.startsWith("image://qsimage/"))
++        return "";
++    if (imageUrl.startsWith("file://") && imageUrl.slice("file://".length).startsWith(cacheDir + "/"))
++        return "";
++    return imageUrl;
++}
+diff --git a/quickshell/Services/NotificationService.qml b/quickshell/Services/NotificationService.qml
+index b1bf2a4..71eaa9a 100644
+--- a/quickshell/Services/NotificationService.qml
++++ b/quickshell/Services/NotificationService.qml
+@@ -9,6 +9,7 @@ import qs.Common
+ import qs.Services
+ import "../Common/Format.js" as Format
+ import "../Common/markdown2html.js" as Markdown2Html
++import "../Common/NotificationImageCache.js" as NotificationImageCache
+ 
+ Singleton {
+     id: root
+@@ -137,13 +138,7 @@ Singleton {
+         if (!wrapper)
+             return;
+         const urg = typeof wrapper.urgency === "number" ? wrapper.urgency : 1;
+-        const imageUrl = wrapper.image || "";
+-        let persistableImage = "";
+-        if (wrapper.persistedImagePath) {
+-            persistableImage = "file://" + wrapper.persistedImagePath;
+-        } else if (imageUrl && !imageUrl.startsWith("image://qsimage/")) {
+-            persistableImage = imageUrl;
+-        }
++        const persistableImage = NotificationImageCache.historyImage(wrapper.persistedImagePath, wrapper.image || "", imageCacheDir);
+         const sourceNotificationId = wrapper.notification?.id?.toString() || "";
+         const timestamp = wrapper.time.getTime();
+         const data = {
+@@ -234,12 +229,9 @@ Singleton {
+     }
+ 
+     function _deleteCachedImage(imagePath) {
+-        if (!imagePath || !imagePath.startsWith("file://"))
+-            return;
+-        const filePath = imagePath.replace("file://", "");
+-        if (filePath.startsWith(imageCacheDir)) {
++        const filePath = NotificationImageCache.cachedImagePath(imagePath, imageCacheDir);
++        if (filePath)
+             Quickshell.execDetached(["rm", "-f", filePath]);
+-        }
+     }
+ 
+     function removeFromHistory(notificationId) {
+diff --git a/quickshell/tests/notification-image-cache.test.mjs b/quickshell/tests/notification-image-cache.test.mjs
+new file mode 100644
+index 0000000..a16d238
+--- /dev/null
++++ b/quickshell/tests/notification-image-cache.test.mjs
+@@ -0,0 +1,31 @@
++import assert from "node:assert/strict";
++import test from "node:test";
++import { loadScript } from "./qml-script.mjs";
++
++const cache = loadScript(new URL("../Common/NotificationImageCache.js", import.meta.url));
++const dir = "/home/u/.cache/DankMaterialShell/notification_images";
++
++test("only images DMS saved into the cache resolve to a deletable path", () => {
++    assert.equal(cache.cachedImagePath("file://" + dir + "/notif_1700000000000_42.png", dir), dir + "/notif_1700000000000_42.png");
++    for (const url of [
++        "file://" + dir + "/../../../.config/niri/config.kdl",
++        "file://" + dir + "/notif_1_2.png/../../x",
++        "file://" + dir + "/sub/notif_1_2.png",
++        "file://" + dir + "/notif_1_2.png.bak",
++        "file://" + dir + "x/notif_1_2.png",
++        "file://" + dir + "/",
++        "file://" + dir,
++        dir + "/notif_1_2.png",
++        "image://qsimage/1",
++        ""
++    ])
++        assert.equal(cache.cachedImagePath(url, dir), "", url);
++});
++
++test("history keeps a sender image only if it cannot be deleted later", () => {
++    assert.equal(cache.historyImage(dir + "/notif_1_2.png", "file:///tmp/a.png", dir), "file://" + dir + "/notif_1_2.png");
++    assert.equal(cache.historyImage("", "file:///usr/share/icons/a.png", dir), "file:///usr/share/icons/a.png");
++    assert.equal(cache.historyImage("", "file://" + dir + "/notif_1_2.png", dir), "");
++    assert.equal(cache.historyImage("", "file://" + dir + "/../../x", dir), "");
++    assert.equal(cache.historyImage("", "image://qsimage/3", dir), "");
++});
diff --git a/pkgs/by-name/du/dux-shell/0002-notifications-sanitize-markup-with-an-allowlist-and-open.patch b/pkgs/by-name/du/dux-shell/0002-notifications-sanitize-markup-with-an-allowlist-and-open.patch
new file mode 100644
index 000000000000..81f325b2f4f1
--- /dev/null
+++ b/pkgs/by-name/du/dux-shell/0002-notifications-sanitize-markup-with-an-allowlist-and-open.patch
@@ -0,0 +1,274 @@
+From 32cf5a7e38e79d286cc4c69466e3af059c671646 Mon Sep 17 00:00:00 2001
+From: Dayan <dayancorvo@gmail.com>
+Date: Tue, 8 Dec 2026 04:22:50 -0300
+Subject: [PATCH 2/4] notifications: sanitize markup with an allowlist and open
+ only web and mail links
+
+---
+ quickshell/Common/HtmlSanitize.js             | 135 ++++++++++++++++++
+ .../Notifications/NotificationCard.qml        |   3 +-
+ quickshell/Services/NotificationService.qml   |  14 +-
+ quickshell/tests/html-sanitize.test.mjs       |  45 ++++++
+ 4 files changed, 188 insertions(+), 9 deletions(-)
+ create mode 100644 quickshell/Common/HtmlSanitize.js
+ create mode 100644 quickshell/tests/html-sanitize.test.mjs
+
+diff --git a/quickshell/Common/HtmlSanitize.js b/quickshell/Common/HtmlSanitize.js
+new file mode 100644
+index 0000000..be697ac
+--- /dev/null
++++ b/quickshell/Common/HtmlSanitize.js
+@@ -0,0 +1,135 @@
++.pragma library
++
++const allowedTags = {
++    "a": true,
++    "b": true,
++    "blockquote": true,
++    "br": true,
++    "code": true,
++    "div": true,
++    "em": true,
++    "h1": true,
++    "h2": true,
++    "h3": true,
++    "h4": true,
++    "h5": true,
++    "h6": true,
++    "i": true,
++    "li": true,
++    "ol": true,
++    "p": true,
++    "pre": true,
++    "s": true,
++    "span": true,
++    "strong": true,
++    "u": true,
++    "ul": true
++};
++
++const voidTags = {
++    "br": true
++};
++
++const tagPattern = /<(\/?)([a-zA-Z][a-zA-Z0-9]*)((?:\s+[^\s"'>\/=]+(?:\s*=\s*(?:"[^"]*"|'[^']*'|[^\s"'=<>`]+))?)*)\s*\/?>/y;
++const attrPattern = /([^\s"'>\/=]+)(?:\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s"'=<>`]+)))?/g;
++
++function codePoint(value) {
++    return value > 0 && value <= 0x10FFFF ? String.fromCodePoint(value) : "\uFFFD";
++}
++
++function decodeEntities(text) {
++    return text.replace(/&(#x[0-9a-fA-F]+|#\d+|amp|lt|gt|quot|apos|colon|tab|newline);?/gi, (match, entity) => {
++        const lower = entity.toLowerCase();
++        if (lower.startsWith("#x"))
++            return codePoint(parseInt(lower.slice(2), 16));
++        if (lower.startsWith("#"))
++            return codePoint(parseInt(lower.slice(1), 10));
++        switch (lower) {
++        case "amp":
++            return "&";
++        case "lt":
++            return "<";
++        case "gt":
++            return ">";
++        case "quot":
++            return "\"";
++        case "apos":
++            return "'";
++        case "colon":
++            return ":";
++        case "tab":
++            return "\t";
++        case "newline":
++            return "\n";
++        }
++        return match;
++    });
++}
++
++function escapeAttribute(text) {
++    return text.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
++}
++
++// Returns the link with surrounding whitespace removed if it uses http, https or mailto, otherwise "".
++function safeLink(url) {
++    if (typeof url !== "string")
++        return "";
++    const cleaned = url.replace(/[\u0000-\u0020\u007f-\u009f]/g, "");
++    if (/^https?:\/\/[^\/\\]/i.test(cleaned) || /^mailto:[^\/\\]/i.test(cleaned))
++        return url.trim();
++    return "";
++}
++
++function isSafeLink(url) {
++    return safeLink(url) !== "";
++}
++
++function rebuildTag(closing, name, attrs) {
++    if (closing)
++        return voidTags[name] ? "" : "</" + name + ">";
++    if (voidTags[name])
++        return "<" + name + "/>";
++    if (name !== "a")
++        return "<" + name + ">";
++    let href = "";
++    attrPattern.lastIndex = 0;
++    let match;
++    while ((match = attrPattern.exec(attrs)) !== null) {
++        if (match[1].toLowerCase() !== "href")
++            continue;
++        href = safeLink(decodeEntities(match[2] ?? match[3] ?? match[4] ?? ""));
++        break;
++    }
++    return href ? "<a href=\"" + escapeAttribute(href) + "\">" : "<a>";
++}
++
++// Allowlist sanitizer for StyledText and RichText. Text between tags is kept, every "<" that does not
++// open an allowed tag is escaped, and allowed tags are rebuilt without attributes except a safe href,
++// so no input, however nested, can reassemble an <img> or any other tag.
++function sanitize(html) {
++    if (!html)
++        return "";
++    const source = String(html).replace(/<!--[\s\S]*?(?:-->|$)/g, "").replace(/<(script|style)\b[\s\S]*?(?:<\/\1\s*>|$)/gi, "");
++    let out = "";
++    let i = 0;
++    while (i < source.length) {
++        const lt = source.indexOf("<", i);
++        if (lt < 0) {
++            out += source.slice(i);
++            break;
++        }
++        out += source.slice(i, lt);
++        tagPattern.lastIndex = lt;
++        const match = tagPattern.exec(source);
++        if (!match) {
++            out += "&lt;";
++            i = lt + 1;
++            continue;
++        }
++        const name = match[2].toLowerCase();
++        if (allowedTags[name])
++            out += rebuildTag(match[1] === "/", name, match[3]);
++        i = lt + match[0].length;
++    }
++    return out;
++}
+diff --git a/quickshell/Modules/Notifications/NotificationCard.qml b/quickshell/Modules/Notifications/NotificationCard.qml
+index 25ab1f2..790d86f 100644
+--- a/quickshell/Modules/Notifications/NotificationCard.qml
++++ b/quickshell/Modules/Notifications/NotificationCard.qml
+@@ -4,6 +4,7 @@ import Quickshell.Services.Notifications
+ import qs.Common
+ import qs.Services
+ import qs.DCommon.Widgets
++import "../../Common/HtmlSanitize.js" as HtmlSanitize
+ 
+ Rectangle {
+     id: root
+@@ -320,7 +321,7 @@ Rectangle {
+                     elide: root.descriptionExpanded ? Text.ElideNone : Text.ElideRight
+                     linkColor: Theme.primary
+                     onLinkActivated: link => {
+-                        if (root.interactive)
++                        if (root.interactive && HtmlSanitize.isSafeLink(link))
+                             Qt.openUrlExternally(link);
+                     }
+ 
+diff --git a/quickshell/Services/NotificationService.qml b/quickshell/Services/NotificationService.qml
+index 71eaa9a..08b2d62 100644
+--- a/quickshell/Services/NotificationService.qml
++++ b/quickshell/Services/NotificationService.qml
+@@ -8,6 +8,7 @@ import Quickshell.Services.Notifications
+ import qs.Common
+ import qs.Services
+ import "../Common/Format.js" as Format
++import "../Common/HtmlSanitize.js" as HtmlSanitize
+ import "../Common/markdown2html.js" as Markdown2Html
+ import "../Common/NotificationImageCache.js" as NotificationImageCache
+ 
+@@ -191,10 +192,7 @@ Singleton {
+                     continue;
+                 const urg = typeof item.urgency === "number" ? item.urgency : 1;
+                 const body = item.body || "";
+-                let htmlBody = item.htmlBody || _resolveHtmlBody(body);
+-                if (htmlBody) {
+-                    htmlBody = htmlBody.replace(/<img\b[^>]*>/gi, "");
+-                }
++                const htmlBody = item.htmlBody ? HtmlSanitize.sanitize(item.htmlBody) : _resolveHtmlBody(body);
+                 const sourceNotificationId = (item.sourceNotificationId || item.id || "").toString();
+                 let historyId = (item.id || "").toString();
+                 if (!historyId || seenIds[historyId]) {
+@@ -971,8 +969,8 @@ Singleton {
+         }
+ 
+         required property Notification notification
+-        readonly property string summary: (notification?.summary ?? "").replace(/<img\b[^>]*>/gi, "")
+-        readonly property string body: (notification?.body ?? "").replace(/<img\b[^>]*>/gi, "")
++        readonly property string summary: notification?.summary ?? ""
++        readonly property string body: notification?.body ?? ""
+         readonly property string htmlBody: root._resolveHtmlBody(body)
+         readonly property string appIcon: notification?.appIcon ?? ""
+         readonly property string appName: {
+@@ -1331,8 +1329,8 @@ Singleton {
+             }
+         }
+ 
+-        // Strip out image tags to prevent IP tracking
+-        return result.replace(/<img\b[^>]*>/gi, "");
++        // No images (they would be fetched, leaking the IP) and only http, https and mailto links
++        return HtmlSanitize.sanitize(result);
+     }
+ 
+     function getGroupKey(wrapper) {
+diff --git a/quickshell/tests/html-sanitize.test.mjs b/quickshell/tests/html-sanitize.test.mjs
+new file mode 100644
+index 0000000..20247c1
+--- /dev/null
++++ b/quickshell/tests/html-sanitize.test.mjs
+@@ -0,0 +1,45 @@
++import assert from "node:assert/strict";
++import test from "node:test";
++import { loadScript } from "./qml-script.mjs";
++
++const sanitizer = loadScript(new URL("../Common/HtmlSanitize.js", import.meta.url));
++
++test("no input reassembles an img or other disallowed tag", () => {
++    const payloads = [
++        "<im<img>g src=https://x.test/p.png>",
++        "<<img src=x>img src=https://x.test>",
++        "<img src=https://x.test/p.png>",
++        "<IMG SRC=\"https://x.test\"/>",
++        "<im<!-- -->g src=https://x.test>",
++        "<scr<script>x</script>ipt>alert(1)</script>",
++        "<a href=\"https://ok.test\"><img src=https://x.test></a>",
++        "<b onmouseover=x style=\"background:url(https://x.test)\">t</b>",
++        "<font color=red><span style=\"background-image:url(https://x.test)\">t</span></font>"
++    ];
++    for (const payload of payloads) {
++        const out = sanitizer.sanitize(payload);
++        assert.doesNotMatch(out, /<(?!\/?(?:a|b|span)\b)[a-z]/i, payload);
++        assert.doesNotMatch(out, /<[^>]*(?:src|style|on\w+)\s*=/i, payload);
++    }
++});
++
++test("allowed formatting survives and links keep only safe hrefs", () => {
++    assert.equal(sanitizer.sanitize("<b>bold</b> <i>it</i><br>x<u>u</u>"), "<b>bold</b> <i>it</i><br/>x<u>u</u>");
++    assert.equal(sanitizer.sanitize("<a href=\"https://a.test/?x=1&amp;y=2\" target=_blank>l</a>"), "<a href=\"https://a.test/?x=1&amp;y=2\">l</a>");
++    assert.equal(sanitizer.sanitize("<a href='mailto:me@a.test'>m</a>"), "<a href=\"mailto:me@a.test\">m</a>");
++    for (const href of ["javascript:alert(1)", "&#106;avascript:alert(1)", "java\tscript:x", "file:///etc/passwd", "data:text/html,x", "dms://plugin/install/x", "//evil.test", "steam://run/1"])
++        assert.equal(sanitizer.sanitize("<a href=\"" + href + "\">l</a>"), "<a>l</a>", href);
++});
++
++test("stray angle brackets stay text", () => {
++    assert.equal(sanitizer.sanitize("a < b > c & d"), "a &lt; b > c & d");
++    assert.equal(sanitizer.sanitize("<a href=\"https://a.test/\"onclick=1>"), "&lt;a href=\"https://a.test/\"onclick=1>");
++});
++
++test("isSafeLink accepts only http, https and mailto", () => {
++    assert.ok(sanitizer.isSafeLink("https://a.test/x"));
++    assert.ok(sanitizer.isSafeLink("http://a.test"));
++    assert.ok(sanitizer.isSafeLink("mailto:me@a.test"));
++    for (const link of ["", "file:///home", "javascript:1", " javascript:1", "dms://plugin/install/x", "/etc/passwd", "https:/x", "smb://host/share"])
++        assert.ok(!sanitizer.isSafeLink(link), link);
++});
diff --git a/pkgs/by-name/du/dux-shell/0003-calendar-sanitize-event-descriptions-before-rendering.patch b/pkgs/by-name/du/dux-shell/0003-calendar-sanitize-event-descriptions-before-rendering.patch
new file mode 100644
index 000000000000..615322c2b6ee
--- /dev/null
+++ b/pkgs/by-name/du/dux-shell/0003-calendar-sanitize-event-descriptions-before-rendering.patch
@@ -0,0 +1,56 @@
+From e4ff4a004ec0b93d7ccd6473ebdf63efdd37f856 Mon Sep 17 00:00:00 2001
+From: Dayan <dayancorvo@gmail.com>
+Date: Tue, 8 Dec 2026 04:22:50 -0300
+Subject: [PATCH 3/4] calendar: sanitize event descriptions before rendering
+ them as rich text
+
+---
+ .../Modules/DDash/Overview/CalendarEventDetail.qml     | 10 +++++++---
+ 1 file changed, 7 insertions(+), 3 deletions(-)
+
+diff --git a/quickshell/Modules/DDash/Overview/CalendarEventDetail.qml b/quickshell/Modules/DDash/Overview/CalendarEventDetail.qml
+index 637cbcbf5..b9353952c 100644
+--- a/quickshell/Modules/DDash/Overview/CalendarEventDetail.qml
++++ b/quickshell/Modules/DDash/Overview/CalendarEventDetail.qml
+@@ -4,6 +4,7 @@ import qs.Services
+ import qs.DCommon.Widgets
+ import qs.Widgets
+ import "../../../Common/Format.js" as Format
++import "../../../Common/HtmlSanitize.js" as HtmlSanitize
+ 
+ Column {
+     id: root
+@@ -65,7 +66,7 @@ Column {
+         if (raw === "")
+             return "";
+         if (_descriptionIsHtml)
+-            return _styleAnchors(raw);
++            return _styleAnchors(HtmlSanitize.sanitize(raw));
+ 
+         const parts = [];
+         let list = "";
+@@ -94,7 +95,7 @@ Column {
+             parts.push(_inlineMarkdown(lines[i]) + "<br/>");
+         }
+         closeList();
+-        return _styleAnchors(parts.join("").replace(/<br\/>$/, ""));
++        return _styleAnchors(HtmlSanitize.sanitize(parts.join("").replace(/<br\/>$/, "")));
+     }
+ 
+     function _timeText() {
+@@ -171,7 +172,10 @@ Column {
+         color: Theme.surfaceText
+         horizontalAlignment: Text.AlignLeft
+         wrapMode: Text.Wrap
+-        onLinkActivated: link => Qt.openUrlExternally(link)
++        onLinkActivated: link => {
++            if (HtmlSanitize.isSafeLink(link))
++                Qt.openUrlExternally(link);
++        }
+ 
+         MouseArea {
+             anchors.fill: parent
+-- 
+2.56.1
+
+
diff --git a/pkgs/by-name/du/dux-shell/0004-plugins-show-source-and-third-party-warning-for-install.patch b/pkgs/by-name/du/dux-shell/0004-plugins-show-source-and-third-party-warning-for-install.patch
new file mode 100644
index 000000000000..98e227df6aaf
--- /dev/null
+++ b/pkgs/by-name/du/dux-shell/0004-plugins-show-source-and-third-party-warning-for-install.patch
@@ -0,0 +1,95 @@
+From c949bbdcd98ce30a1ee62c02898d0db7b27b44e1 Mon Sep 17 00:00:00 2001
+From: Dayan <dayancorvo@gmail.com>
+Date: Tue, 8 Dec 2026 04:24:28 -0300
+Subject: [PATCH 4/4] plugins: show source and third-party warning for install
+ links, install disabled
+
+---
+ quickshell/Modules/Settings/PluginBrowser.qml | 33 ++++++++++++++++---
+ 1 file changed, 28 insertions(+), 5 deletions(-)
+
+diff --git a/quickshell/Modules/Settings/PluginBrowser.qml b/quickshell/Modules/Settings/PluginBrowser.qml
+index 8c1d8ba21..15b6012bd 100644
+--- a/quickshell/Modules/Settings/PluginBrowser.qml
++++ b/quickshell/Modules/Settings/PluginBrowser.qml
+@@ -8,6 +8,7 @@ import qs.Services
+ import qs.DCommon.Widgets
+ import qs.Widgets
+ import qs.Modules.Settings.Widgets
++import "../../Common/HtmlSanitize.js" as HtmlSanitize
+ import "../../Common/PluginRanking.js" as PluginRanking
+ 
+ RegistryBrowserWindow {
+@@ -768,6 +769,10 @@ RegistryBrowserWindow {
+         ensureSelectedVisible();
+     }
+ 
++    function thirdPartyWarning() {
++        return I18n.tr("Third-party plugins are created by the community and are not officially supported by %1.\n\nThese plugins may pose security and privacy risks - install at your own risk.", "third-party plugin warning, %1 is the product name").arg("Dux Modular Shell");
++    }
++
+     function setThirdPartyVisible(show) {
+         if (!show) {
+             SessionData.setShowThirdPartyPlugins(false);
+@@ -776,7 +781,7 @@ RegistryBrowserWindow {
+         }
+         thirdPartyConfirm.showWithOptions({
+             title: I18n.tr("Third-Party Plugin Warning"),
+-            message: I18n.tr("Third-party plugins are created by the community and are not officially supported by %1.\n\nThese plugins may pose security and privacy risks - install at your own risk.", "third-party plugin warning, %1 is the product name").arg("Dux Modular Shell"),
++            message: thirdPartyWarning(),
+             confirmText: I18n.tr("I Understand"),
+             cancelText: I18n.tr("Cancel"),
+             onConfirm: () => {
+@@ -821,27 +826,45 @@ RegistryBrowserWindow {
+                 return;
+             if (response.error) {
+                 loadError = response.error;
++                checkPendingInstall();
+                 return;
+             }
+             allPlugins = response.result || [];
+             updateFilteredPlugins();
++            checkPendingInstall();
+         }, force === true);
+         if (DMSService.apiVersion >= 8)
+             DMSService.listInstalled(undefined, force === true);
+     }
+ 
++    // A dms://plugin/install link can come from any web page, so it names the author, source and
++    // third-party status like the browser does, and the plugin stays disabled until the user enables it.
+     function checkPendingInstall() {
+-        if (!PopoutService.pendingPluginInstall || pendingInstallHandled)
++        if (!PopoutService.pendingPluginInstall || pendingInstallHandled || isLoading)
+             return;
+         pendingInstallHandled = true;
+-        var pluginId = PopoutService.pendingPluginInstall;
++        const pluginId = PopoutService.pendingPluginInstall;
+         PopoutService.pendingPluginInstall = "";
++        const plugin = allPlugins.find(p => p.id === pluginId);
++        if (!plugin) {
++            ToastService.showError(I18n.tr("Plugin not found: %1", "plugin settings page error, %1 is the plugin id").arg(pluginId));
++            return;
++        }
++        const name = plugin.name || plugin.id;
++        const lines = [I18n.tr("Install plugin '%1' from the DMS registry?", "plugin installation confirmation").arg(name), I18n.tr("by %1", "author attribution").arg(plugin.author || I18n.tr("Unknown", "unknown author"))];
++        if (plugin.repo)
++            lines.push(plugin.repo);
++        if (!plugin.firstParty)
++            lines.push(thirdPartyWarning());
++        lines.push(I18n.tr("Plugin is disabled - enable in Plugins settings to use"));
+         installConfirm.showWithOptions({
+             "title": I18n.tr("Install Plugin", "plugin installation dialog title"),
+-            "message": I18n.tr("Install plugin '%1' from the DMS registry?", "plugin installation confirmation").arg(pluginId),
++            "message": lines.join("\n\n"),
++            "reviewUrl": HtmlSanitize.isSafeLink(plugin.repo || "") ? plugin.repo : "",
+             "confirmText": I18n.tr("Install", "install action button"),
+             "cancelText": I18n.tr("Cancel"),
+-            "onConfirm": () => installPlugin(pluginId, pluginId, true),
++            "danger": !plugin.firstParty,
++            "onConfirm": () => installPlugin(plugin.id, name, false),
+             "onCancel": () => hide()
+         });
+     }
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/du/dux-shell/0005-backup-refuse-archive-links-that-escape-the-config-dir-on.patch b/pkgs/by-name/du/dux-shell/0005-backup-refuse-archive-links-that-escape-the-config-dir-on.patch
new file mode 100644
index 000000000000..56b1ee507561
--- /dev/null
+++ b/pkgs/by-name/du/dux-shell/0005-backup-refuse-archive-links-that-escape-the-config-dir-on.patch
@@ -0,0 +1,221 @@
+From f5cf85a4864423691ebc75a5a17a827e28bd3663 Mon Sep 17 00:00:00 2001
+From: Dayan <dayancorvo@gmail.com>
+Date: Tue, 8 Dec 2026 04:20:25 -0300
+Subject: [PATCH] backup: refuse archive links that escape the config dir on
+ restore
+
+---
+ core/internal/backup/backup.go      | 63 ++++++++++++++++++--
+ core/internal/backup/backup_test.go | 91 +++++++++++++++++++++++++++++
+ 2 files changed, 150 insertions(+), 4 deletions(-)
+ create mode 100644 core/internal/backup/backup_test.go
+
+diff --git a/core/internal/backup/backup.go b/core/internal/backup/backup.go
+index 560b8c6d8..68c508935 100644
+--- a/core/internal/backup/backup.go
++++ b/core/internal/backup/backup.go
+@@ -6,8 +6,10 @@ import (
+ 	"fmt"
+ 	"io"
+ 	"os"
++	"path"
+ 	"path/filepath"
+ 	"strings"
++	"syscall"
+ 	"time"
+ )
+ 
+@@ -139,6 +141,16 @@ func validateArchive(archivePath string) error {
+ 		if !strings.HasPrefix(name, dirName+"/") && name != dirName {
+ 			return fmt.Errorf("not a DMS backup: unexpected entry %s", header.Name)
+ 		}
++		switch header.Typeflag {
++		case tar.TypeSymlink:
++			if filepath.IsAbs(header.Linkname) || !insideDir(path.Join(path.Dir(name), filepath.ToSlash(header.Linkname))) {
++				return fmt.Errorf("unsafe symlink in archive: %s -> %s", header.Name, header.Linkname)
++			}
++		case tar.TypeLink:
++			if filepath.IsAbs(header.Linkname) || !insideDir(path.Clean(filepath.ToSlash(header.Linkname))) {
++				return fmt.Errorf("unsafe hardlink in archive: %s -> %s", header.Name, header.Linkname)
++			}
++		}
+ 		if name == dirName+"/settings.json" {
+ 			hasSettings = true
+ 		}
+@@ -153,23 +165,33 @@ func validateArchive(archivePath string) error {
+ 	return nil
+ }
+ 
++func insideDir(name string) bool {
++	return name == dirName || strings.HasPrefix(name, dirName+"/")
++}
++
++// extract never writes through a symlink, whether it was in the archive or already on disk, so a
++// link entry cannot redirect a later entry outside destParent.
+ func extract(archivePath, destParent string) error {
++	if err := os.MkdirAll(destParent, 0o755); err != nil {
++		return err
++	}
+ 	return walkArchive(archivePath, func(header *tar.Header, tr *tar.Reader) error {
+ 		target := filepath.Join(destParent, filepath.Clean(header.Name))
++		mode := os.FileMode(header.Mode).Perm()
+ 
+ 		switch header.Typeflag {
+ 		case tar.TypeDir:
+-			return os.MkdirAll(target, os.FileMode(header.Mode))
++			return mkdirNoFollow(destParent, target, mode)
+ 		case tar.TypeSymlink:
+-			if err := os.MkdirAll(filepath.Dir(target), 0o755); err != nil {
++			if err := mkdirNoFollow(destParent, filepath.Dir(target), 0o755); err != nil {
+ 				return err
+ 			}
+ 			return os.Symlink(header.Linkname, target)
+ 		case tar.TypeReg:
+-			if err := os.MkdirAll(filepath.Dir(target), 0o755); err != nil {
++			if err := mkdirNoFollow(destParent, filepath.Dir(target), 0o755); err != nil {
+ 				return err
+ 			}
+-			f, err := os.OpenFile(target, os.O_CREATE|os.O_WRONLY|os.O_TRUNC, os.FileMode(header.Mode))
++			f, err := os.OpenFile(target, os.O_CREATE|os.O_WRONLY|os.O_TRUNC|syscall.O_NOFOLLOW, mode)
+ 			if err != nil {
+ 				return err
+ 			}
+@@ -182,6 +204,39 @@ func extract(archivePath, destParent string) error {
+ 	})
+ }
+ 
++// mkdirNoFollow creates dir and its missing parents below root, failing if any of them already
++// exists as something other than a real directory.
++func mkdirNoFollow(root, dir string, mode os.FileMode) error {
++	rel, err := filepath.Rel(root, dir)
++	if err != nil {
++		return err
++	}
++	if rel == "." {
++		return nil
++	}
++	cur := root
++	for _, part := range strings.Split(rel, string(filepath.Separator)) {
++		cur = filepath.Join(cur, part)
++		info, err := os.Lstat(cur)
++		switch {
++		case err == nil && info.IsDir():
++			continue
++		case err == nil:
++			return fmt.Errorf("refusing to write through %s: not a directory", cur)
++		case !os.IsNotExist(err):
++			return err
++		}
++		perm := os.FileMode(0o755)
++		if cur == dir {
++			perm = mode
++		}
++		if err := os.Mkdir(cur, perm); err != nil {
++			return err
++		}
++	}
++	return nil
++}
++
+ func walkArchive(archivePath string, visit func(*tar.Header, *tar.Reader) error) error {
+ 	f, err := os.Open(archivePath)
+ 	if err != nil {
+diff --git a/core/internal/backup/backup_test.go b/core/internal/backup/backup_test.go
+new file mode 100644
+index 000000000..662cb6197
+--- /dev/null
++++ b/core/internal/backup/backup_test.go
+@@ -0,0 +1,91 @@
++package backup
++
++import (
++	"archive/tar"
++	"compress/gzip"
++	"os"
++	"path/filepath"
++	"testing"
++)
++
++func writeTar(t *testing.T, path string, headers []tar.Header, bodies map[string]string) {
++	t.Helper()
++	f, err := os.Create(path)
++	if err != nil {
++		t.Fatal(err)
++	}
++	gz := gzip.NewWriter(f)
++	tw := tar.NewWriter(gz)
++	for i := range headers {
++		h := headers[i]
++		body := bodies[h.Name]
++		if h.Typeflag == tar.TypeReg {
++			h.Size = int64(len(body))
++		}
++		if err := tw.WriteHeader(&h); err != nil {
++			t.Fatal(err)
++		}
++		if h.Typeflag == tar.TypeReg {
++			if _, err := tw.Write([]byte(body)); err != nil {
++				t.Fatal(err)
++			}
++		}
++	}
++	for _, c := range []interface{ Close() error }{tw, gz, f} {
++		if err := c.Close(); err != nil {
++			t.Fatal(err)
++		}
++	}
++}
++
++func TestRestoreDoesNotWriteOutsideConfig(t *testing.T) {
++	settings := tar.Header{Name: "dms/settings.json", Typeflag: tar.TypeReg, Mode: 0o644}
++	cases := map[string][]tar.Header{
++		"absolute symlink then file": {
++			settings,
++			{Name: "dms/x", Typeflag: tar.TypeSymlink, Linkname: "VICTIM"},
++			{Name: "dms/x", Typeflag: tar.TypeReg, Mode: 0o644},
++		},
++		"relative escaping symlink then file": {
++			settings,
++			{Name: "dms/x", Typeflag: tar.TypeSymlink, Linkname: "../../victim"},
++			{Name: "dms/x", Typeflag: tar.TypeReg, Mode: 0o644},
++		},
++		"symlinked dir then file inside": {
++			settings,
++			{Name: "dms/d", Typeflag: tar.TypeSymlink, Linkname: "VICTIMDIR"},
++			{Name: "dms/d/victim", Typeflag: tar.TypeReg, Mode: 0o644},
++		},
++		"hardlink outside": {
++			settings,
++			{Name: "dms/x", Typeflag: tar.TypeLink, Linkname: "VICTIM"},
++		},
++	}
++
++	for name, headers := range cases {
++		t.Run(name, func(t *testing.T) {
++			home := t.TempDir()
++			t.Setenv("XDG_CONFIG_HOME", filepath.Join(home, ".config"))
++			victim := filepath.Join(home, "victim")
++			writeFile(t, victim, "original")
++
++			for i := range headers {
++				switch headers[i].Linkname {
++				case "VICTIM":
++					headers[i].Linkname = victim
++				case "VICTIMDIR":
++					headers[i].Linkname = home
++				}
++			}
++			archive := filepath.Join(home, "evil.tar.gz")
++			writeTar(t, archive, headers, map[string]string{"dms/settings.json": "{}", "dms/x": "pwned", "dms/d/victim": "pwned"})
++
++			if _, err := Restore(archive); err == nil {
++				t.Fatal("Restore accepted an archive that writes outside the config dir")
++			}
++			if got := readFile(t, victim); got != "original" {
++				t.Fatalf("victim = %q, overwritten through the archive", got)
++			}
++		})
++	}
++}
+-- 
+2.56.1
diff --git a/pkgs/by-name/du/dux-shell/0006-themes-reject-unsafe-theme-ids.patch b/pkgs/by-name/du/dux-shell/0006-themes-reject-unsafe-theme-ids.patch
new file mode 100644
index 000000000000..359fd2c5b1c4
--- /dev/null
+++ b/pkgs/by-name/du/dux-shell/0006-themes-reject-unsafe-theme-ids.patch
@@ -0,0 +1,173 @@
+From 04c0ed2dd4fb7041d67d1612905fbd32716be2cd Mon Sep 17 00:00:00 2001
+From: Dayan Cabrera Corvo <155103930+DayanCabrera2003@users.noreply.github.com>
+Date: Wed, 9 Dec 2026 11:39:10 -0300
+Subject: [PATCH] themes: reject unsafe theme IDs
+
+Backported from commit 04c0ed2dd4fb7041d67d1612905fbd32716be2cd
+("Hardening: shell quoting, private dirs instead of /tmp, and id validation"),
+keeping only the theme-ID validation changes.
+
+---
+diff --git a/core/internal/themes/manager.go b/core/internal/themes/manager.go
+index e6ede02..ff397f2 100644
+--- a/core/internal/themes/manager.go
++++ b/core/internal/themes/manager.go
+@@ -7,6 +7,7 @@ import (
+ 	"path/filepath"
+ 
+ 	"github.com/duxlabs-dev/dux-shell/core/internal/log"
++	"github.com/duxlabs-dev/dux-shell/core/internal/utils"
+ 	"github.com/duxlabs-dev/dux-shell/core/internal/version"
+ 	"github.com/spf13/afero"
+ )
+@@ -38,7 +39,10 @@ func getThemesDir() string {
+ }
+ 
+ func (m *Manager) IsInstalled(theme Theme) (bool, error) {
+-	path := m.getInstalledPath(theme.ID)
++	path, err := m.getInstalledPath(theme.ID)
++	if err != nil {
++		return false, err
++	}
+ 	exists, err := afero.Exists(m.fs, path)
+ 	if err != nil {
+ 		return false, err
+@@ -46,16 +50,26 @@ func (m *Manager) IsInstalled(theme Theme) (bool, error) {
+ 	return exists, nil
+ }
+ 
+-func (m *Manager) getInstalledDir(themeID string) string {
+-	return filepath.Join(m.themesDir, themeID)
++func (m *Manager) getInstalledDir(themeID string) (string, error) {
++	if !utils.IsSafePathComponent(themeID) {
++		return "", fmt.Errorf("invalid theme id: %q", themeID)
++	}
++	return filepath.Join(m.themesDir, themeID), nil
+ }
+ 
+-func (m *Manager) getInstalledPath(themeID string) string {
+-	return filepath.Join(m.getInstalledDir(themeID), "theme.json")
++func (m *Manager) getInstalledPath(themeID string) (string, error) {
++	dir, err := m.getInstalledDir(themeID)
++	if err != nil {
++		return "", err
++	}
++	return filepath.Join(dir, "theme.json"), nil
+ }
+ 
+ func (m *Manager) Install(theme Theme, registryThemeDir string) error {
+-	themeDir := m.getInstalledDir(theme.ID)
++	themeDir, err := m.getInstalledDir(theme.ID)
++	if err != nil {
++		return err
++	}
+ 
+ 	exists, err := afero.DirExists(m.fs, themeDir)
+ 	if err != nil {
+@@ -89,6 +103,9 @@ func (m *Manager) copyPreviewFiles(srcDir, dstDir string, theme Theme) {
+ 
+ 	if theme.Variants != nil {
+ 		for _, v := range theme.Variants.Options {
++			if !utils.IsSafePathComponent(v.ID) {
++				continue
++			}
+ 			previews = append(previews,
+ 				fmt.Sprintf("preview-%s.svg", v.ID),
+ 				fmt.Sprintf("preview-%s-dark.svg", v.ID),
+@@ -122,7 +139,10 @@ func (m *Manager) InstallFromRegistry(registry *Registry, themeID string) error
+ }
+ 
+ func (m *Manager) Update(theme Theme) error {
+-	themePath := m.getInstalledPath(theme.ID)
++	themePath, err := m.getInstalledPath(theme.ID)
++	if err != nil {
++		return err
++	}
+ 
+ 	exists, err := afero.Exists(m.fs, themePath)
+ 	if err != nil {
+@@ -150,7 +170,10 @@ func (m *Manager) Uninstall(theme Theme) error {
+ }
+ 
+ func (m *Manager) UninstallByID(themeID string) error {
+-	themeDir := m.getInstalledDir(themeID)
++	themeDir, err := m.getInstalledDir(themeID)
++	if err != nil {
++		return err
++	}
+ 
+ 	exists, err := afero.DirExists(m.fs, themeDir)
+ 	if err != nil {
+@@ -200,7 +223,10 @@ func (m *Manager) ListInstalled() ([]string, error) {
+ }
+ 
+ func (m *Manager) GetInstalledTheme(themeID string) (*Theme, error) {
+-	themePath := m.getInstalledPath(themeID)
++	themePath, err := m.getInstalledPath(themeID)
++	if err != nil {
++		return nil, err
++	}
+ 
+ 	data, err := afero.ReadFile(m.fs, themePath)
+ 	if err != nil {
+diff --git a/core/internal/themes/manager_test.go b/core/internal/themes/manager_test.go
+new file mode 100644
+index 0000000..bcdfdf3
+--- /dev/null
++++ b/core/internal/themes/manager_test.go
+@@ -0,0 +1,33 @@
++package themes
++
++import (
++	"testing"
++
++	"github.com/spf13/afero"
++)
++
++func TestManagerRejectsUnsafeThemeIDs(t *testing.T) {
++	for _, id := range []string{"", ".", "..", "../..", "../../..", "a/b", `a\b`} {
++		t.Run(id, func(t *testing.T) {
++			fs := afero.NewMemMapFs()
++			m := &Manager{fs: fs, themesDir: "/home/u/.config/dms/themes"}
++			keep := "/home/u/.config/dms/settings.json"
++			if err := afero.WriteFile(fs, keep, []byte("{}"), 0o644); err != nil {
++				t.Fatal(err)
++			}
++
++			if err := m.UninstallByID(id); err == nil {
++				t.Fatal("UninstallByID accepted an unsafe id")
++			}
++			if err := m.Install(Theme{ID: id, Name: "evil"}, "/registry/themes/evil"); err == nil {
++				t.Fatal("Install accepted an unsafe id")
++			}
++			if exists, _ := afero.Exists(fs, keep); !exists {
++				t.Fatal("an unsafe theme id removed files outside the themes dir")
++			}
++			if exists, _ := afero.Exists(fs, "/home/u/.config/theme.json"); exists {
++				t.Fatal("an unsafe theme id wrote outside the themes dir")
++			}
++		})
++	}
++}
+diff --git a/core/internal/utils/paths.go b/core/internal/utils/paths.go
+index f030cc3..1b9acf6 100644
+--- a/core/internal/utils/paths.go
++++ b/core/internal/utils/paths.go
+@@ -24,6 +24,15 @@ func XDGConfigHome() string { return paths.XDGConfigHome() }
+ 
+ func ExpandPath(path string) (string, error) { return paths.ExpandPath(path) }
+ 
++// IsSafePathComponent rejects ids that aren't a single path component, so filepath.Join can't
++// resolve (and later RemoveAll) outside the directory they are joined to.
++func IsSafePathComponent(s string) bool {
++	if s == "" || s == "." || s == ".." {
++		return false
++	}
++	return !strings.ContainsAny(s, "/\\")
++}
++
+ func XDGPicturesDir() string {
+ 	if dir := os.Getenv("XDG_PICTURES_DIR"); dir != "" {
+ 		if expanded, err := ExpandPath(dir); err == nil {
+-- 
+2.56.1
diff --git a/pkgs/by-name/du/dux-shell/package.nix b/pkgs/by-name/du/dux-shell/package.nix
index 16fe8047eafd..0aaba1b1e39d 100644
--- a/pkgs/by-name/du/dux-shell/package.nix
+++ b/pkgs/by-name/du/dux-shell/package.nix
@@ -43,6 +43,27 @@ buildGo127Module (
 
     sourceRoot = "${finalAttrs.src.name}/core";
 
+    # Backport security fixes from 2.2.0 (GHSA-4fq9-8r29-r9cp,
+    # GHSA-wwpw-hhm8-gx5q, GHSA-h62f-9474-xc9q); 2.2.0 itself adds the new
+    # dux-qt-runtime dependency.
+    patches = [
+      ./0001-notifications-only-delete-cached-images-dms-saved-itself.patch
+      ./0002-notifications-sanitize-markup-with-an-allowlist-and-open.patch
+      ./0003-calendar-sanitize-event-descriptions-before-rendering.patch
+      ./0004-plugins-show-source-and-third-party-warning-for-install.patch
+      ./0005-backup-refuse-archive-links-that-escape-the-config-dir-on.patch
+      ./0006-themes-reject-unsafe-theme-ids.patch
+    ];
+
+    # Patches are relative to the repository root.
+    patchFlags = [
+      "-p1"
+      "-d"
+      ".."
+    ];
+
+    prePatch = "chmod -R u+w ../quickshell";
+
     vendorHash = "sha256-VP9hmrJwlnjISkLGPjn5Qd7DTbnZrv0KqlgclzXE1Bw=";
 
     tags = [ "withshell" ];
@@ -61,8 +82,6 @@ buildGo127Module (
     ];
 
     preBuild = ''
-      chmod -R u+w ../quickshell
-
       substituteInPlace ../quickshell/assets/pam/fprint \
         --replace-fail pam_fprintd.so ${fprintd}/lib/security/pam_fprintd.so \
         --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so \
