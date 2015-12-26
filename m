From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.py-sonic: fix SSL protocol usage
Date: Sat, 26 Dec 2015 07:52:45 +0000
Message-ID: <11954.patch.bb6497ad37af@nixpkgs.nixlore.dev>
In-Reply-To: <11954@nixpkgs.nixlore.dev>
References: <11954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11954/commits/bb6497ad37af07da1b456638939fe7120756f5f7
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../py-sonic-ssl-security.patch               | 120 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 122 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-sonic-ssl-security.patch

diff --git a/pkgs/development/python-modules/py-sonic-ssl-security.patch b/pkgs/development/python-modules/py-sonic-ssl-security.patch
new file mode 100644
index 000000000000..81341155430a
--- /dev/null
+++ b/pkgs/development/python-modules/py-sonic-ssl-security.patch
@@ -0,0 +1,120 @@
+--- a/libsonic/connection.py	2016-01-14 15:23:11.728608619 +0000
++++ b/libsonic/connection.py	2016-01-14 15:26:20.786183521 +0000
+@@ -27,36 +27,13 @@
+ logger = logging.getLogger(__name__)
+ 
+ class HTTPSConnectionChain(httplib.HTTPSConnection):
+-    _preferred_ssl_protos = (
+-        ('TLSv1', ssl.PROTOCOL_TLSv1),
+-        ('SSLv3', ssl.PROTOCOL_SSLv3),
+-        ('SSLv23', ssl.PROTOCOL_SSLv23),
+-    )
+-    _ssl_working_proto = None
+-
+     def connect(self):
+         sock = socket.create_connection((self.host, self.port), self.timeout)
+         if self._tunnel_host:
+             self.sock = sock
+             self._tunnel()
+-        if self._ssl_working_proto is not None:
+-            # If we have a working proto, let's use that straight away
+-            logger.debug("Using known working proto: '%s'",
+-                         self._ssl_working_proto)
+-            self.sock = ssl.wrap_socket(sock, self.key_file, self.cert_file,
+-                ssl_version=self._ssl_working_proto)
++            self.sock = ssl.wrap_socket(sock, self.key_file, self.cert_file)
+             return
+-        # Try connecting via the different SSL protos in preference order
+-        for proto_name, proto in self._preferred_ssl_protos:
+-            try:
+-                self.sock = ssl.wrap_socket(sock, self.key_file, self.cert_file,
+-                    ssl_version=proto)
+-            except:
+-                pass
+-            else:
+-                # Cache the working ssl version
+-                HTTPSConnectionChain._ssl_working_proto = proto
+-                break
+ 
+ 
+ class HTTPSHandlerChain(urllib2.HTTPSHandler):
+@@ -308,7 +285,7 @@
+                                 artists for the given folder ID from
+                                 the getMusicFolders call
+         ifModifiedSince:int     If specified, return a result if the artist
+-                                collection has changed since the given 
++                                collection has changed since the given
+                                 unix timestamp
+ 
+         Returns a dict like the following:
+@@ -2333,10 +2310,10 @@
+         position:int        The position, in milliseconds, within the current
+                             playing song
+ 
+-        Saves the state of the play queue for this user. This includes 
+-        the tracks in the play queue, the currently playing track, and 
+-        the position within this track. Typically used to allow a user to 
+-        move between different clients/apps while retaining the same play 
++        Saves the state of the play queue for this user. This includes
++        the tracks in the play queue, the currently playing track, and
++        the position within this track. Typically used to allow a user to
++        move between different clients/apps while retaining the same play
+         queue (for instance when listening to an audio book).
+         """
+         methodName = 'savePlayQueue'
+@@ -2345,7 +2322,7 @@
+             qids = [qids]
+ 
+         q = self._getQueryDict({'current': current, 'position': position})
+-        
++
+         req = self._getRequestWithLists(viewName, {'id', qids}, q)
+         res = self._doInfoReq(req)
+         self._checkStatus(res)
+@@ -2355,16 +2332,16 @@
+         """
+         since 1.12.0
+ 
+-        Returns the state of the play queue for this user (as set by 
+-        savePlayQueue). This includes the tracks in the play queue, 
+-        the currently playing track, and the position within this track. 
+-        Typically used to allow a user to move between different 
+-        clients/apps while retaining the same play queue (for instance 
++        Returns the state of the play queue for this user (as set by
++        savePlayQueue). This includes the tracks in the play queue,
++        the currently playing track, and the position within this track.
++        Typically used to allow a user to move between different
++        clients/apps while retaining the same play queue (for instance
+         when listening to an audio book).
+         """
+         methodName = 'getPlayQueue'
+         viewName = '%s.view' % methodName
+-        
++
+         req = self._getRequest(viewName)
+         res = self._doInfoReq(req)
+         self._checkStatus(res)
+@@ -2381,9 +2358,9 @@
+         """
+         methodName = 'getTopSongs'
+         viewName = '%s.view' % methodName
+-        
++
+         q = {'artist': artist, 'count': count}
+-        
++
+         req = self._getRequest(viewName, q)
+         res = self._doInfoReq(req)
+         self._checkStatus(res)
+@@ -2399,9 +2376,9 @@
+         """
+         methodName = 'getNewestPodcasts'
+         viewName = '%s.view' % methodName
+-        
++
+         q = {'count': count}
+-        
++
+         req = self._getRequest(viewName, q)
+         res = self._doInfoReq(req)
+         self._checkStatus(res)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a5dbfacc5c0..811905b93ca3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13833,6 +13833,8 @@ in modules // {
       sha256 = "0wq4j56r6gnfhi9xjcn5jzyrg5ll41x0zg6xys7cw1v4fdsqd7hp";
     };
 
+    patches = [ ../development/python-modules/py-sonic-ssl-security.patch ];
+
     meta = {
       description = "A python library to wrap the Subsonic REST API ";
       license = licenses.gpl3;
