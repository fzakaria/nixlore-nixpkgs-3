From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] hackish script to compare JSON from Guix and Nix package to compare where the two deviate
Date: Thu, 25 May 2017 22:08:39 +0000
Message-ID: <26105.patch.183a391fbad7@nixpkgs.nixlore.dev>
In-Reply-To: <26105@nixpkgs.nixlore.dev>
References: <26105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26105/commits/183a391fbad76ee9898486cacbb73330246bc9b1
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/nix-guix-correlate.py | 81 +++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 maintainers/scripts/nix-guix-correlate.py

diff --git a/maintainers/scripts/nix-guix-correlate.py b/maintainers/scripts/nix-guix-correlate.py
new file mode 100644
index 000000000000..206b46bc4943
--- /dev/null
+++ b/maintainers/scripts/nix-guix-correlate.py
@@ -0,0 +1,81 @@
+#!/usr/bin/python
+
+import os, sys, json
+
+guixjsonfilename = '/tmp/packages-guix.json'
+nixjsonfilename = '/tmp/packages.json'
+
+guixfile = open(guixjsonfilename, 'rb')
+nixfile = open(nixjsonfilename, 'rb')
+
+guixdata = guixfile.read()
+guixfile.close()
+
+nixdata = nixfile.read()
+nixfile.close()
+
+guixjson = json.loads(guixdata)
+nixjson = json.loads(nixdata)
+
+guixpackagetoversion = {}
+guixurltopackage = {}
+
+for i in guixjson:
+	packagename = i['name']
+	packageversion = i['version']
+	guixpackagetoversion[packagename] = packageversion
+	homepage = i['home-page']
+	guixurltopackage[homepage] = packagename
+
+nixpackagetoversion = {}
+nixurltopackage = {}
+
+for i in nixjson['packages']:
+	packagenameversion = nixjson['packages'][i]['name']
+	if 'meta' in nixjson['packages'][i]:
+		if 'homepage' in nixjson['packages'][i]['meta']:
+			homepage = nixjson['packages'][i]['meta']['homepage']
+			if homepage != []:
+				if not isinstance(homepage, list):
+					nixurltopackage[homepage] = packagenameversion
+	if not packagenameversion.startswith(i):
+		newpkg = i.split('.', 1)
+		if len(newpkg) == 2:
+			if packagenameversion.startswith(newpkg[1]):
+				packageversion = packagenameversion[len(newpkg[1])+1:]
+				packagename = packagenameversion[:len(newpkg[1])]
+				nixpackagetoversion[packagename] = packageversion
+	else:
+		packageversion = packagenameversion[len(i)+1:]
+		packagename = packagenameversion[:len(i)]
+		nixpackagetoversion[packagename] = packageversion
+
+guixpackagenames = guixpackagetoversion.keys()
+guixpackagenames.sort()
+
+packagesame = []
+for i in guixpackagenames:
+	if i in nixpackagetoversion:
+		if guixpackagetoversion[i] != nixpackagetoversion[i]:
+			packagesame.append(i)
+
+packagelengths = map(lambda x: len(x), packagesame)
+packagelengths.sort(reverse=True)
+maxpackagelength = packagelengths[0]
+
+guixversionlengths = map(lambda x: len(x), guixpackagetoversion.values())
+guixversionlengths.sort(reverse=True)
+nixversionlengths = map(lambda x: len(x), nixpackagetoversion.values())
+nixversionlengths.sort(reverse=True)
+maxversionnix = nixversionlengths[0]
+maxversionguix = guixversionlengths[0]
+
+## name + " " + guixversion + " " + nixversion
+tablerowlen = maxpackagelength + maxversionnix + maxversionguix + 2
+
+#print '{:<-*tablerowlen}'.format("")
+print ('{:->%d}' % tablerowlen).format("")
+print ('{:>%d}' % maxpackagelength).format("package name"), ('{:>%d}' % maxversionguix).format("GUIX"), ('{:>%d}' % maxversionnix).format("Nix")
+print ('{:->%d}' % tablerowlen).format("")
+for i in packagesame:
+	print ('{:>%d}' % maxpackagelength).format(i), ('{:>%d}' % maxversionguix).format(guixpackagetoversion[i]), ('{:>%d}' % maxversionnix).format(nixpackagetoversion[i])
