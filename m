From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] Add todo
Date: Mon, 04 Jun 2018 22:57:06 +0000
Message-ID: <41467.patch.69403b20fb5d@nixpkgs.nixlore.dev>
In-Reply-To: <41467@nixpkgs.nixlore.dev>
References: <41467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41467/commits/69403b20fb5dd67970eb51027902e90792ab5185
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 zncTodo.org | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 zncTodo.org

diff --git a/zncTodo.org b/zncTodo.org
new file mode 100644
index 000000000000..a8f1311210a7
--- /dev/null
+++ b/zncTodo.org
@@ -0,0 +1,9 @@
+- Maybe detach old config style from new one? Would clean up stuff
+- Certainly move all old config style definitions into their own file, the current file is too big
+- znc modules: make them declare which type they are (combination of global/user/network) then use that info to check whether the settings are valid. Automatically add them to the znc modules when they are used somewhere. No more stringly types module adding (the current modules already declare their name already which is nice).
+- Maybe change the type of the semantic config file to something that checks for more properties and adds some convenience functions. E.g. with the current semantic config you have to specify the server as a string of servername, optional "+" if ssl, the server port and the password. Could be made into an option set with these properties instead.
+
+
+More advanced stuff:
+- Generate module configs, which can currently only be set at runtime through an irc client. These module configs are pretty much just key value pairs, but each module would have to specify its options. And options can be globally, per network or per user.
+- Add proper testing with qemu.
