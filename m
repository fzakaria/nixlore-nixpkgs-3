From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: Make callout marks in code unselectable
Date: Tue, 14 Jan 2020 15:10:02 +0000
Message-ID: <77683.patch.1e6265afe924@nixpkgs.nixlore.dev>
In-Reply-To: <77683@nixpkgs.nixlore.dev>
References: <77683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77683/commits/1e6265afe9240469ae562e98013137ec872e5949
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make example copying easier.
---
 doc/overrides.css | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/doc/overrides.css b/doc/overrides.css
index cc21645a0dda..73901a3f543b 100644
--- a/doc/overrides.css
+++ b/doc/overrides.css
@@ -1,6 +1,8 @@
 .docbook .xref img[src^=images\/callouts\/],
 .screen img,
-.programlisting img {
+.programlisting img,
+.literallayout img,
+.synopsis img {
     width: 1em;
 }
 
@@ -8,7 +10,11 @@
     width: 1.5em;
 }
 
-.prompt {
+.prompt,
+.screen img,
+.programlisting img,
+.literallayout img,
+.synopsis img {
     -moz-user-select: none;
     -webkit-user-select: none;
     -ms-user-select: none;
