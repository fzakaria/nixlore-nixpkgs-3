From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Adds happstack-fastcgi with patches. Upstream developer has been contacted.
Date: Tue, 31 Dec 2013 09:43:38 +0000
Message-ID: <1436.patch.5d59c76dafd3@nixpkgs.nixlore.dev>
In-Reply-To: <1436@nixpkgs.nixlore.dev>
References: <1436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1436/commits/5d59c76dafd36f166b1086c4738f1b442d386339
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell/happstack/HttpVersion.patch       | 90 +++++++++++++++++++
 .../haskell/happstack/happstack-fastcgi.nix   | 20 +++++
 pkgs/top-level/haskell-packages.nix           |  2 +
 3 files changed, 112 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/happstack/HttpVersion.patch
 create mode 100644 pkgs/development/libraries/haskell/happstack/happstack-fastcgi.nix

diff --git a/pkgs/development/libraries/haskell/happstack/HttpVersion.patch b/pkgs/development/libraries/haskell/happstack/HttpVersion.patch
new file mode 100644
index 000000000000..2ba0cfd1f909
--- /dev/null
+++ b/pkgs/development/libraries/haskell/happstack/HttpVersion.patch
@@ -0,0 +1,90 @@
+--- ./src/Happstack/Server/FastCGI.hs	2013-12-30 18:21:26.765265522 -0500
++++ ./src/Happstack/Server/FastCGI.hs.patched	2013-12-30 19:42:47.147349894 -0500
+@@ -19,8 +19,11 @@
+ import Data.Char (toLower)
+ import Data.List (isPrefixOf)
+ import Happstack.Server
+-import Happstack.Server.HTTP.Types (Request (..), Version (Version))
++import Happstack.Server.Types (Request (..), HttpVersion (HttpVersion))
++import Happstack.Server.Internal.Monads(runServerPartT)
+ import Network.CGI.Monad (CGIRequest, cgiVars, cgiRequestBody, cgiGet)
++import Happstack.Server.Internal.Cookie (parseCookies)
++import Control.Concurrent.MVar (newMVar, MVar(..))
+ import Network.CGI.Protocol (maybeRead)
+ import Network.FastCGI
+ import qualified Data.ByteString.Lazy as BS
+@@ -57,15 +60,16 @@
+ toHappstackRequest :: CGIRequest -> CGI Request
+ toHappstackRequest rq = do
+   i <- cgiInputs
++  b <- cgiBody rq
+   return $ Request { rqMethod  = cgiMethod  rq
+                    , rqPaths   = cgiPaths   rq
+                    , rqUri	   = cgiUri     rq
+                    , rqQuery   = cgiQuery   rq
+-                   , rqInputs  = i
++                   , rqInputsQuery  = i
+                    , rqCookies = cgiCookies rq
+                    , rqVersion = cgiVersion rq
+                    , rqHeaders = cgiHeaders rq
+-                   , rqBody    = cgiBody    rq
++                   , rqBody    = b
+                    , rqPeer    = cgiPeer    rq
+                    }
+ 
+@@ -101,7 +105,7 @@
+ cgiCookies :: CGIRequest -> [(String, H.Cookie)]
+ cgiCookies = map cookieWithName . either (const []) id . parseCookies . str "HTTP_COOKIE"
+ 
+-cgiVersion :: CGIRequest -> Version
++cgiVersion :: CGIRequest -> HttpVersion
+ cgiVersion = parseProtocol . str "SERVER_PROTOCOL"
+ 
+ cgiHeaders :: CGIRequest -> Headers
+@@ -111,8 +115,8 @@
+            . M.toList
+            . cgiVars
+ 
+-cgiBody :: CGIRequest -> RqBody
+-cgiBody = Body . cgiRequestBody
++cgiBody :: CGIRequest -> CGI (MVar RqBody)
++cgiBody = liftIO . newMVar . Body . cgiRequestBody
+ 
+ cgiPeer :: CGIRequest -> (String, Int)
+ cgiPeer r = (str "REMOTE_ADDR" r, withDef 0 (r ? "REMOTE_PORT" >>= maybeRead)) -- TODO
+@@ -135,10 +139,10 @@
+ 
+ 
+ -- | Parse the HTTP protocol
+-parseProtocol :: String -> Version
+-parseProtocol "HTTP/0.9" = Version 0 9
+-parseProtocol "HTTP/1.0" = Version 1 0
+-parseProtocol "HTTP/1.1" = Version 1 1
++parseProtocol :: String -> HttpVersion
++parseProtocol "HTTP/0.9" = HttpVersion 0 9
++parseProtocol "HTTP/1.0" = HttpVersion 1 0
++parseProtocol "HTTP/1.1" = HttpVersion 1 1
+ parseProtocol _          = error "Invalid HTTP Version"
+ 
+ -- | Gives an input key/value given an input key
+@@ -147,7 +151,7 @@
+   filename    <- getInputFilename k
+   value       <- withDef (BS.empty) <$> getInputFPS k
+   contentType <- withDef ""         <$> getInputContentType k
+-  return (k,  Input { inputValue       = value
++  return (k,  Input { inputValue       = Right value
+                     , inputFilename    = filename
+                     , inputContentType = convertContentType $ parseContentType contentType 
+                     })
+@@ -160,10 +164,7 @@
+ 
+ -- | Transforms a ServerPartT into a function. This is a copy of simpleHTTP'
+ processRequest :: (ToMessage b, Monad m, Functor m) => ServerPartT m b -> Request -> m Response
+-processRequest hs req =  (runWebT $ runServerPartT hs req) >>= (return . (maybe standardNotFound id))
+-    where
+-        standardNotFound = H.setHeader "Content-Type" "text/html" $ toResponse "Not found"
+-
++processRequest = simpleHTTP''
+ 
+ --------------------------------------------------
+ -- Copied straight from Lemmih's old happs-fastcgi
diff --git a/pkgs/development/libraries/haskell/happstack/happstack-fastcgi.nix b/pkgs/development/libraries/haskell/happstack/happstack-fastcgi.nix
new file mode 100644
index 000000000000..f0125b962dde
--- /dev/null
+++ b/pkgs/development/libraries/haskell/happstack/happstack-fastcgi.nix
@@ -0,0 +1,20 @@
+{ cabal, cgi, fastcgi, happstackServer, mtl, utf8String }:
+
+cabal.mkDerivation (self: {
+  pname = "happstack-fastcgi";
+  version = "0.1.4";
+  sha256 = "0jgrwvqlskphp0ixvyvg09d7xfm1brxyjr4dlaq235n6v7f0kvmb";
+  buildDepends = [ cgi fastcgi happstackServer mtl utf8String ];
+  patches = [ ./HttpVersion.patch ];
+  /*patchPhase = ''*/
+    /*substituteInPlace src/Happstack/Server/FastCGI.hs --replace "Happstack.Server.HTTP.Types" "Happstack.Server.Types" \*/
+        /*--replace "*/
+
+    /*'';*/
+  meta = {
+    description = "Happstack extension for use with FastCGI";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.tomberek ];
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 72dcc10a1556..8a319182e031 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1178,6 +1178,8 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
 
   happstackLite = callPackage ../development/libraries/haskell/happstack/happstack-lite.nix {};
 
+  happstackFastCGI = callPackage ../development/libraries/haskell/happstack/happstack-fastcgi.nix {};
+
   hashable_1_1_2_5 = callPackage ../development/libraries/haskell/hashable/1.1.2.5.nix {};
   hashable_1_2_1_0 = callPackage ../development/libraries/haskell/hashable/1.2.1.0.nix {};
   hashable = self.hashable_1_2_1_0;
