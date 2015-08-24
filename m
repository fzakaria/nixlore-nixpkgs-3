From: "Diego Berrocal" <cestdiego@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix scrolling with UTF-8 characters in Conky
Date: Mon, 24 Aug 2015 04:03:54 +0000
Message-ID: <9417.patch.0bd678cae8a5@nixpkgs.nixlore.dev>
In-Reply-To: <9417@nixpkgs.nixlore.dev>
References: <9417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9417/commits/0bd678cae8a50a78bbee2b5b20cb66275a9e73d5
X-GitHub-Login: CestDiego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using Conky with
[https://github.com/mgarratt/spotify-control](spotify-control) and when
having songs with special characters (which happened to me more often
than not) the whole UI broke down. Then I realized it was a known bug,
but it has a
[https://wiki.archlinux.org/index.php/Conky#Fix_scrolling_with_UTF-8_multibyte_characters](fix).

This is my  first contribution and it's not really a lot of code. But
I'm open to change this to an optional value if you think it should be
like that. (because in arch linux it is another `package`)

I think though this is an important thing to fix.
---
 pkgs/os-specific/linux/conky/default.nix      |  2 +
 .../linux/conky/scroll-utf8-aware.patch       | 90 +++++++++++++++++++
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/os-specific/linux/conky/scroll-utf8-aware.patch

diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index c54d4aa6319b..a20efc2d1ab4 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -86,6 +86,8 @@ stdenv.mkDerivation rec {
     ++ optional  weatherXoapSupport libxml2
     ;
 
+  patches = [ ./scroll-utf8-aware.patch ];
+
   configureFlags =
     let flag = state: flags: if state then map (x: "--enable-${x}")  flags
                                       else map (x: "--disable-${x}") flags;
diff --git a/pkgs/os-specific/linux/conky/scroll-utf8-aware.patch b/pkgs/os-specific/linux/conky/scroll-utf8-aware.patch
new file mode 100644
index 000000000000..2e8b809b8daa
--- /dev/null
+++ b/pkgs/os-specific/linux/conky/scroll-utf8-aware.patch
@@ -0,0 +1,90 @@
+--- a/src/scroll.c
++++ b/src/scroll.c
+@@ -34,12 +34,33 @@
+ 
+ struct scroll_data {
+ 	char *text;
++	unsigned int show_orig;
+ 	unsigned int show;
+ 	unsigned int step;
+ 	unsigned int start;
+ 	long resetcolor;
+ };
+ 
++int utf8_charlen(char c) {
++	unsigned char uc = (unsigned char) c;
++	int len = 0;
++
++	if ((uc & 0x80) == 0)
++		return 1;
++
++	while ((uc & 0x80) != 0) {
++		++len;
++		uc <<= 1;
++	}
++
++	return (len > 0 && len <= 4) ? len : -1;
++}
++
++int is_utf8_char_tail(char c) {
++	unsigned char uc = (unsigned char) c;
++	return (uc & 0xc0) == 0x80;
++}
++
+ void parse_scroll_arg(struct text_object *obj, const char *arg, void *free_at_crash)
+ {
+ 	struct scroll_data *sd;
+@@ -60,15 +81,18 @@ void parse_scroll_arg(struct text_object *obj, const char *arg, void *free_at_cr
+ 		sd->step = 1;
+ 	}
+ 	sd->text = malloc(strlen(arg + n1) + sd->show + 1);
++	// sd->show value may change when there are UTF-8 chars to be shown, so
++	// save its origin value
++	sd->show_orig = sd->show;
+ 
+ 	if (strlen(arg) > sd->show) {
+ 		for(n2 = 0; (unsigned int) n2 < sd->show; n2++) {
+-		    sd->text[n2] = ' ';
++			sd->text[n2] = ' ';
+ 		}
+ 		sd->text[n2] = 0;
+ 	}
+ 	else
+-	    sd->text[0] = 0;
++		sd->text[0] = 0;
+ 
+ 	strcat(sd->text, arg + n1);
+ 	sd->start = 0;
+@@ -82,9 +106,13 @@ void print_scroll(struct text_object *obj, char *p, int p_max_size, struct infor
+ {
+ 	struct scroll_data *sd = obj->data.opaque;
+ 	unsigned int j, colorchanges = 0, frontcolorchanges = 0, visibcolorchanges = 0, strend;
++	int charlen = 0;
++	unsigned int utf8lenfix = 0;
+ 	char *pwithcolors;
+ 	char buf[max_user_text];
+ 
++	sd->show = sd->show_orig;
++
+ 	if (!sd)
+ 		return;
+ 
+@@ -109,6 +137,18 @@ void print_scroll(struct text_object *obj, char *p, int p_max_size, struct infor
+ 	while(*(buf + sd->start) == SPECIAL_CHAR) {
+ 		sd->start++;
+ 	}
++	//skip parts of UTF-8 character which messes up display
++	while(is_utf8_char_tail(*(buf + sd->start))) {
++		sd->start++;
++	}
++	//extend length to be shown for wide characters
++	j = 0;
++	while(j < sd->show + visibcolorchanges + utf8lenfix) {
++		charlen = utf8_charlen(*(buf + sd->start + j));
++		utf8lenfix += (charlen > 1 ? charlen - 1 : 0);
++		j += charlen;
++	}
++	sd->show = sd->show_orig + utf8lenfix;
+ 	//place all chars that should be visible in p, including colorchanges
+ 	for(j=0; j < sd->show + visibcolorchanges; j++) {
+ 		p[j] = *(buf + sd->start + j);
\ No newline at end of file
