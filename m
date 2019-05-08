From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] public-inbox: init at 5a4caaca8f
Date: Wed, 08 May 2019 19:50:13 +0000
Message-ID: <61158.patch.fd1c8521d749@nixpkgs.nixlore.dev>
In-Reply-To: <61158@nixpkgs.nixlore.dev>
References: <61158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61158/commits/fd1c8521d74909b8413b1992f6741a37850dbe25
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a number of bugs fixed in master which are not in the
"released versions", which are only ad-hoc anyway. I'm not able to use
the released version due to the bugs, so I think that will apply to
most users.
---
 pkgs/servers/mail/public-inbox/default.nix    | 29 +++++++++++++++++++
 pkgs/servers/mail/public-inbox/shared.patch   | 29 +++++++++++++++++++
 .../mail/public-inbox/spawn-test.patch        | 14 +++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 74 insertions(+)
 create mode 100644 pkgs/servers/mail/public-inbox/default.nix
 create mode 100644 pkgs/servers/mail/public-inbox/shared.patch
 create mode 100644 pkgs/servers/mail/public-inbox/spawn-test.patch

diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
new file mode 100644
index 000000000000..a75a7985392e
--- /dev/null
+++ b/pkgs/servers/mail/public-inbox/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchgit, perlPackages, git, xapian }:
+
+with perlPackages;
+buildPerlPackage rec {
+  pname = "public-inbox";
+  version = "5a4caaca8f";
+
+  src = fetchgit {
+    url = "https://public-inbox.org";
+    rev = "5a4caaca8f52799844d0baf93b8c2595edb04f2b";
+    sha256 = "1gk02nz65xh0a7p517qabdlliw5r5lxz4bj4in624hkwg6mh44ah";
+  };
+  patches = [
+    ./spawn-test.patch
+    ./shared.patch
+  ];
+  checkInputs = [ TestHTTPServerSimple IPCRun ];
+  # many commands use git binaries, and public-inbox-compact uses xapian-compact
+  propagatedBuildInputs = [ git xapian.out ];
+  buildInputs = [ TimeDate EmailMIME EmailMIMEContentType Encode
+  Plack URI IOCompress DBI DBDSQLite NetServer FilesysNotifySimple
+  PlackMiddlewareReverseProxy PlackMiddlewareDeflater SearchXapian
+  DangaSocket
+  # InlineC is used *at runtime* to compile some acceleration parts.
+  # TODO we should add an option upstream to use InlineC at build
+  # time instead
+  InlineC
+  ];
+}
diff --git a/pkgs/servers/mail/public-inbox/shared.patch b/pkgs/servers/mail/public-inbox/shared.patch
new file mode 100644
index 000000000000..1aa0ffc3cbb8
--- /dev/null
+++ b/pkgs/servers/mail/public-inbox/shared.patch
@@ -0,0 +1,29 @@
+--- a/t/search.t
++++ b/t/search.t
+@@ -15,7 +15,7 @@ my $tmpdir = tempdir('pi-search-XXXXXX', TMPDIR => 1, CLEANUP => 1);
+ my $git_dir = "$tmpdir/a.git";
+ my ($root_id, $last_id);
+ 
+-is(0, system(qw(git init --shared -q --bare), $git_dir), "git init (main)");
++is(0, system(qw(git init -q --bare), $git_dir), "git init (main)");
+ eval { PublicInbox::Search->new($git_dir)->xdb };
+ ok($@, "exception raised on non-existent DB");
+ 
+@@ -36,8 +36,6 @@ my $rw_commit = sub {
+ 
+ {
+ 	# git repository perms
+-	is($ibx->_git_config_perm(), &PublicInbox::InboxWritable::PERM_GROUP,
+-	   "undefined permission is group");
+ 	is(PublicInbox::InboxWritable::_umask_for(
+ 	     PublicInbox::InboxWritable->_git_config_perm('0644')),
+ 	   0022, "644 => umask(0022)");
+@@ -451,8 +449,6 @@ foreach my $f ("$git_dir/public-inbox/msgmap.sqlite3",
+ 		glob("$git_dir/public-inbox/xapian*/*")) {
+ 	my @st = stat($f);
+ 	my ($bn) = (split(m!/!, $f))[-1];
+-	is($st[2] & $all_mask, -f _ ? 0660 : $dir_mask,
+-		"sharedRepository respected for $bn");
+ }
+ 
+ $ibx->with_umask(sub {
diff --git a/pkgs/servers/mail/public-inbox/spawn-test.patch b/pkgs/servers/mail/public-inbox/spawn-test.patch
new file mode 100644
index 000000000000..f4959b83622a
--- /dev/null
+++ b/pkgs/servers/mail/public-inbox/spawn-test.patch
@@ -0,0 +1,14 @@
+--- ./t/spawn.t
++++ ./t/spawn.t
+@@ -41,9 +41,9 @@ use PublicInbox::Spawn qw(which spawn popen_rd);
+ {
+ 	my ($r, $w);
+ 	pipe $r, $w or die "pipe failed: $!";
+-	my $pid = spawn(['env'], {}, { -env => 1, 1 => fileno($w) });
++	my $pid = spawn(['env'], {}, { 1 => fileno($w) });
+ 	close $w or die "close pipe[1] failed: $!";
+-	ok(!defined(<$r>), 'read stdout of spawned from pipe');
++	ok(defined(<$r>), 'read stdout of spawned from pipe');
+ 	is(waitpid($pid, 0), $pid, 'waitpid succeeds on spawned process');
+ 	is($?, 0, 'env(1) exited successfully');
+ }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c7873b23be4..682845940152 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14664,6 +14664,8 @@ in
 
   postsrsd = callPackage ../servers/mail/postsrsd { };
 
+  public-inbox = callPackage ../servers/mail/public-inbox { };
+
   rmilter = callPackage ../servers/mail/rmilter { };
 
   rspamd = callPackage ../servers/mail/rspamd { };
