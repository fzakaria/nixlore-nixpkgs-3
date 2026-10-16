From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] bulwark-plugins: add missing plugins from extension store
Date: Fri, 16 Oct 2026 17:47:16 +0000
Message-ID: <574920.patch.4741c966a3a8@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/4741c966a3a8f41eb864e9baca1cb59b71187082
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 429 ++++++++++++++++++++++++++++
 1 file changed, 429 insertions(+)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index b1ae891a9c3e..17c4a9fcf4ff 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   buildNpmPackage,
+  fetchFromCodeberg,
   fetchFromGitHub,
   fetchzip,
   nix-update,
@@ -68,6 +69,60 @@ in
 
   inherit mkBulwarkPlugin;
 
+  ai-assistant = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-ai-assistant";
+    version = "2.6.5";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "ai-assistant@${finalAttrs.version}";
+      hash = "sha256-g4nwkqS6A6/Lpdz54CoDgqLV30TTt3S1twLr9GfJV7U=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/ai-assistant";
+    npmDepsHash = "sha256-Xw6E8I6O1yDS4WKJZteMDYTHE31KBi3C9r/DU8Bidg4=";
+    meta = {
+      description = "Write, rewrite, translate and proofread emails, and summarise messages, with an OpenAI-compatible service (OpenAI, Ollama, ...) or Anthropic";
+      homepage = "https://extensions.bulwarkmail.org/extension/ai-assistant";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  auto-tag = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-auto-tag";
+    version = "1.4.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "auto-tag@${finalAttrs.version}";
+      hash = "sha256-gSnaBs7BNu5qnnlS0HRI6AJ2m4PSQN1wIvjoyqbvjTw=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/auto-tag";
+    npmDepsHash = "sha256-BYhQxlKmUjcmzrQYn1d/PKPuGfnZHNpFHi+o4OOfKEI=";
+    meta = {
+      description = "Automatically tags incoming emails based on configurable rules";
+      homepage = "https://extensions.bulwarkmail.org/extension/auto-tag";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  birthdays = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-birthdays";
+    version = "1.2.3";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "birthdays@${finalAttrs.version}";
+      hash = "sha256-WReZaVjlUT2QxzsLQ+JpKAJsP2Oz8TnLwJxMhZzjr4w=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/birthdays";
+    npmDepsHash = "sha256-CAwVxEFEQAjRi4hkTiJACVgjmPzw4Nyfr2LOCORSNKI=";
+    meta = {
+      description = "Upcoming birthdays from your contacts in the sidebar, reminders on the day and a few days before, a quick birthday greeting and, if you like, birthday events in your calendar";
+      homepage = "https://extensions.bulwarkmail.org/extension/birthdays";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
   calendar-agenda = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-calendar-agenda";
     version = "1.2.1";
@@ -84,6 +139,77 @@ in
       maintainers = with lib.maintainers; [ Cameo007 ];
     };
   });
+  calendar-true-end-to-end = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-calendar-true-end-to-end";
+    version = "1.1.1";
+    src = fetchFromGitHub {
+      owner = "paulhenry46";
+      repo = "calendar-plugin";
+      tag = finalAttrs.version;
+      hash = "sha256-ZgtmORIkUGIkl6QqRl10CQuvnZ6irxnKTsp8BjBuHMQ=";
+    };
+    npmDepsHash = "sha256-DEseFrdLlY+0V5VgodC58reLH9foPTqVsltX1LtqU8w=";
+    meta = {
+      description = "End-to-end Calendar for webmail: Encrypts and decrypts calendar events using the keys you use for emails";
+      homepage = "https://extensions.bulwarkmail.org/extension/calendar-true-end-to-end";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  category-tabs = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-category-tabs";
+    version = "1.2.4";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "category-tabs@${finalAttrs.version}";
+      hash = "sha256-j+36PaUI2nzrEsqxItXlF2+Mh+zViTsc8l3GrASt178=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/category-tabs";
+    npmDepsHash = "sha256-onYKPMSWlqUIyNaBt+8nnPg1pJknrbHqCFyUKGxRlGU=";
+    meta = {
+      description = "Gmail-style inbox tabs (Primary / Social / Promotions / Updates) for Bulwark's message list";
+      homepage = "https://extensions.bulwarkmail.org/extension/category-tabs";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  email-stats = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-email-stats";
+    version = "1.4.1";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "email-stats@${finalAttrs.version}";
+      hash = "sha256-WM6Lcm7g5MNgYZjUj8mX3afp/vwbqdrYhWLXo3lj6q8=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/email-stats";
+    npmDepsHash = "sha256-1Q+u+Ai5xdQtnjk8xvzTy5atYASkK6KYlDO90TsZR3A=";
+    meta = {
+      description = "Sidebar section showing email activity statistics";
+      homepage = "https://extensions.bulwarkmail.org/extension/email-stats";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  email-to-task = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-email-to-task";
+    version = "1.3.1";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "email-to-task@${finalAttrs.version}";
+      hash = "sha256-diccBMMH3KB/jvQA4R1ZWFW7gdPs/wu9lOMDwWG62+g=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/email-to-task";
+    npmDepsHash = "sha256-nP8da1IAwMfeBhokMMbVpKTaswlHfWf7U0sWm9lruVM=";
+    meta = {
+      description = "Turn a message into a task in Bulwark's own tasks, Vikunja, Todoist or a CalDAV task list, with a link back to the message and a due date taken from the text";
+      homepage = "https://extensions.bulwarkmail.org/extension/email-to-task";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
   external-link-warning = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-external-link-warning";
     version = "1.2.1";
@@ -116,6 +242,40 @@ in
       maintainers = with lib.maintainers; [ Cameo007 ];
     };
   });
+  external-recipient-warning = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-external-recipient-warning";
+    version = "1.1.1";
+    src = fetchzip {
+      url = "https://extensions.bulwarkmail.org/api/v1/bundle/external-recipient-warning/${finalAttrs.version}";
+      hash = "sha256-VpDlaYj8LQqlMnLZrkfmta+siUf6lzhoqzUiI4cksiU=";
+      extension = "zip";
+      stripRoot = false;
+    };
+    meta = {
+      description = "Warns before sending email to recipients outside your safe-domain list, and flags incoming messages from external senders with a banner";
+      homepage = "https://extensions.bulwarkmail.org/extension/external-recipient-warning";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  e-invoice = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-e-invoice";
+    version = "1.1.5";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "e-invoice@${finalAttrs.version}";
+      hash = "sha256-yb9Rx0PQtoEjndJIewA8M0E25iZM8wFRvzUBW0yS3QA=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/e-invoice";
+    npmDepsHash = "sha256-b13tsbnTx1dB4LzjM6Z2kksHpw+yaGjO4fs+68WISXc=";
+    meta = {
+      description = "Shows XRechnung and ZUGFeRD / Factur-X invoices in Bulwark as a readable invoice, and forwards them to your accounting address in one click";
+      homepage = "https://extensions.bulwarkmail.org/extension/e-invoice";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
   gravatar = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-gravatar";
     version = "1.3.1";
@@ -132,6 +292,24 @@ in
       maintainers = with lib.maintainers; [ Cameo007 ];
     };
   });
+  immich = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-immich";
+    version = "1.1.2";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "immich@${finalAttrs.version}";
+      hash = "sha256-jFHdHFux5JXwzl9rHJsfn0Iknh4bXeVncwyY+7aKezo=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/immich";
+    npmDepsHash = "sha256-BJFsAqTaP5w7+E/DuPfGtw8ecx9KZnLjGggoL/toN1Q=";
+    meta = {
+      description = "Attach photos and videos from your Immich library to the message you are writing, and save photos and videos you receive to Immich";
+      homepage = "https://extensions.bulwarkmail.org/extension/immich";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
   impersonation-notice = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-impersonation-notice";
     version = "1.2.5";
@@ -164,6 +342,24 @@ in
       maintainers = with lib.maintainers; [ Cameo007 ];
     };
   });
+  languagetool = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-languagetool";
+    version = "1.1.2";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "languagetool@${finalAttrs.version}";
+      hash = "sha256-diccBMMH3KB/jvQA4R1ZWFW7gdPs/wu9lOMDwWG62+g=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/languagetool";
+    npmDepsHash = "sha256-L75dCTYMehahtx63EvshALYGa/S7l8Jy9npkV7MTtlM=";
+    meta = {
+      description = "Underlines spelling, grammar and style mistakes while you write, with suggestions to fix them";
+      homepage = "https://extensions.bulwarkmail.org/extension/languagetool";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
   libravatar = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-libravatar";
     version = "1.0.0";
@@ -180,6 +376,41 @@ in
       maintainers = with lib.maintainers; [ Cameo007 ];
     };
   });
+  mail-cleanup = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-mail-cleanup";
+    version = "1.1.1";
+    src = fetchFromCodeberg {
+      owner = "excubitor";
+      repo = "bulwark-mail-cleanup";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-ldHrLzUuNUQ8OyhRu4JUxYZWc8Pll9axP3/X0ozlpNg=";
+    };
+    npmDepsHash = "sha256-CJgWlwQYBFZhlYJjSowUJ7BklwENmZK0CnH+OFWin1E=";
+    meta = {
+      description = "Outlook-style Sweep for Bulwark Mail: clean up a sender’s messages after N Days, until now and from now on";
+      homepage = "https://extensions.bulwarkmail.org/extension/mail-cleanup";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  nextcloud = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-nextcloud";
+    version = "1.4.4";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "nextcloud@${finalAttrs.version}";
+      hash = "sha256-4cCehS4uv/e6YrIE2K+sPpNHUgidyQZGZ/bt1ywTxv8=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/nextcloud";
+    npmDepsHash = "sha256-pFlqckLtLsa/Quu7eM4zMCL4ulGggswezuJ4bWP3sGQ=";
+    meta = {
+      description = "Connect your Nextcloud: attach files from it, send large files as share links, and save attachments and messages to it";
+      homepage = "https://extensions.bulwarkmail.org/extension/nextcloud";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
   openpgp = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-openpgp";
     version = "1.1.6";
@@ -197,6 +428,78 @@ in
       maintainers = with lib.maintainers; [ Cameo007 ];
     };
   });
+  outlook-style-headers = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-outlook-style-headers";
+    version = "1.3.0";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "outlook-style-headers@${finalAttrs.version}";
+      hash = "sha256-gSnaBs7BNu5qnnlS0HRI6AJ2m4PSQN1wIvjoyqbvjTw=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/outlook-style-headers";
+    npmDepsHash = "sha256-e/ro7xEL2dDQop208aiB3Y0AH+uLVWarBoe2oj6VwiQ=";
+    meta = {
+      description = "Replaces the default reply/forward quote header with an Outlook-style From / Sent / To / Cc / Subject block";
+      homepage = "https://extensions.bulwarkmail.org/extension/outlook-style-headers";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  paperless = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-paperless";
+    version = "1.4.4";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "paperless@${finalAttrs.version}";
+      hash = "sha256-Gg7jpL5bPyKQYvYAHWq6AYgF0wWBBJ0yUm7triULv0g=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/paperless";
+    npmDepsHash = "sha256-HsbJ2Rovb7enpgk6UxwrVOm8xdhhZsgNhUK1YqzzPvA=";
+    meta = {
+      description = "Send attachments and messages to Paperless-ngx, find your documents there and attach them to new mail";
+      homepage = "https://extensions.bulwarkmail.org/extension/paperless";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  papra = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-papra";
+    version = "1.1.2";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "papra@${finalAttrs.version}";
+      hash = "sha256-lfUFfT7Ndp0cPX1um2aN7zTJPpw/XA+Vp0SJ0xkgkFg=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/papra";
+    npmDepsHash = "sha256-GUPLIPVMdpp8t3244i2M4h4Q1m6DrAttC+Hoeb6S9TQ=";
+    meta = {
+      description = "Send attachments and messages to Paperless-ngx, find your documents there and attach them to new mail";
+      homepage = "https://extensions.bulwarkmail.org/extension/papra";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  parcels = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-parcels";
+    version = "1.3.4";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "parcels@${finalAttrs.version}";
+      hash = "sha256-JpFyM4cYCxtzDj7T5owycNhTlNfylXTB/d9wgOWU6ak=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/parcels";
+    npmDepsHash = "sha256-8SufawF3FpGAdAjFUo/BXgTYNB55Mgu6udoZu3u92MM=";
+    meta = {
+      description = "Finds tracking numbers in your mail, shows where each parcel is and tells you when its status changes";
+      homepage = "https://extensions.bulwarkmail.org/extension/parcels";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
   pgp-true-end-to-end = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-pgp-true-end-to-end";
     version = "2.0.0";
@@ -230,6 +533,42 @@ in
       maintainers = with lib.maintainers; [ Cameo007 ];
     };
   });
+  reply-all-guardrail = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-reply-all-guardrail";
+    version = "1.4.1";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "reply-all-guardrail@${finalAttrs.version}";
+      hash = "sha256-jEllVBefriBlaJw0a4KnvIIg6tAQ+AW0jhSlxKJ4jFY=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/reply-all-guardrail";
+    npmDepsHash = "sha256-Xvc+ZwdYRlztQuWD+5xmz/324/Ff2mcrF2UPVQQ3Db8=";
+    meta = {
+      description = "Asks for confirmation before reply-all (and optionally before any send) when the recipient count crosses a threshold";
+      homepage = "https://extensions.bulwarkmail.org/extension/reply-all-guardrail";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  send-checks = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-send-checks";
+    version = "1.1.2";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "send-checks@${finalAttrs.version}";
+      hash = "sha256-sfGBjqPSCYZG9t1owLsNmW3Ux4X1zK9MDf9S6oQgD70=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/send-checks";
+    npmDepsHash = "sha256-Ogy6YypIsKqdKqXo8BqLwXsi61OB5CNXoLQi4IzTLFU=";
+    meta = {
+      description = "Checks a message before it is sent: IBANs, payment card numbers, keywords and your own patterns in the subject, text and text attachments, and attachment types and sizes";
+      homepage = "https://extensions.bulwarkmail.org/extension/send-checks";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
   smime = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-smime";
     version = "1.0.2";
@@ -246,6 +585,24 @@ in
       maintainers = with lib.maintainers; [ Cameo007 ];
     };
   });
+  snooze = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-snooze";
+    version = "0.1.8";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "snooze@${finalAttrs.version}";
+      hash = "sha256-SKaUksYfIs1PP9ex6Lz/oW2H5g9Nsf3L1pZ8+HJuI+A=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/snooze";
+    npmDepsHash = "sha256-u2NJMa15BfspAo45NubO0w8btEdGveUfHCJCefgMadQ=";
+    meta = {
+      description = "Put a message aside until a date and time";
+      homepage = "https://extensions.bulwarkmail.org/extension/snooze";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
   spam-score = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-spam-score";
     version = "1.0.0";
@@ -262,4 +619,76 @@ in
       maintainers = with lib.maintainers; [ Cameo007 ];
     };
   });
+  subway-surfers = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-subway-surfers";
+    version = "2.0.1";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "subway-surfers@${finalAttrs.version}";
+      hash = "sha256-nm9QxvAFb3U6cb27iviTqGnommCrqgaDXp4e7XjZ78M=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/subway-surfers";
+    npmDepsHash = "sha256-O+afpsIgrTDA1OKh6XFHzxd7d8WqPC6cFQndfh2vEqU=";
+    meta = {
+      description = "Plays Subway Surfers gameplay next to the message you write";
+      homepage = "https://extensions.bulwarkmail.org/extension/subway-surfers";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  team-inbox = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-team-inbox";
+    version = "1.1.2";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "team-inbox@${finalAttrs.version}";
+      hash = "sha256-kcFXkeOJc/x5/jckqZ7qWese79JNPwYX4lR4gKUKxcw=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/team-inbox";
+    npmDepsHash = "sha256-n/WJPQxMzq20qKP5A4mCCiUZHiHDSbL9sqOHV8t2lmg=";
+    meta = {
+      description = "Assign messages in a team mailbox (a Stalwart group account) to a member and mark them done";
+      homepage = "https://extensions.bulwarkmail.org/extension/team-inbox";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  timezones = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-timezones";
+    version = "1.2.2";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "timezones@${finalAttrs.version}";
+      hash = "sha256-DlsGGoSGXwtCskiPkU6yN9XMIFo7dCF4OnHU02Amjh0=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/timezones";
+    npmDepsHash = "sha256-iiI1zlnOmJvsfWLlXbmXWeFCAuKWtIeMMAIt/fEGiB8=";
+    meta = {
+      description = "Shows the time where the people you write to are";
+      homepage = "https://extensions.bulwarkmail.org/extension/timezones";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
+  translate = mkBulwarkPlugin (finalAttrs: {
+    pname = "bulwark-plugin-translate";
+    version = "1.6.2";
+    src = fetchFromGitHub {
+      owner = "bulwarkmail";
+      repo = "plugins";
+      tag = "translate@${finalAttrs.version}";
+      hash = "sha256-CHZdncy8gOALKX6zDrmXrEoF98ij8eTjWygG7BkNjLg=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/translate";
+    npmDepsHash = "sha256-Q3a2IAQgEsdCwy5m3LqdwkEBEyMmEJ+vI49YoEJDLTQ=";
+    meta = {
+      description = "Translate received emails into your preferred language using a free public translation API (MyMemory by default, LibreTranslate optional)";
+      homepage = "https://extensions.bulwarkmail.org/extension/translate";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [ Cameo007 ];
+    };
+  });
 }
