From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Removed patch file
Date: Tue, 31 Dec 2013 09:43:40 +0000
Message-ID: <1436.patch.c689d0a8b1c7@nixpkgs.nixlore.dev>
In-Reply-To: <1436@nixpkgs.nixlore.dev>
References: <1436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1436/commits/c689d0a8b1c79c6cfd6234125d1ede5f0b42e529
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell/happstack/HttpVersion.patch       | 90 -------------------
 1 file changed, 90 deletions(-)
 delete mode 100644 pkgs/development/libraries/haskell/happstack/HttpVersion.patch

diff --git a/pkgs/development/libraries/haskell/happstack/HttpVersion.patch b/pkgs/development/libraries/haskell/happstack/HttpVersion.patch
deleted file mode 100644
index 2ba0cfd1f909..000000000000
--- a/pkgs/development/libraries/haskell/happstack/HttpVersion.patch
+++ /dev/null
@@ -1,90 +0,0 @@
---- ./src/Happstack/Server/FastCGI.hs	2013-12-30 18:21:26.765265522 -0500
-+++ ./src/Happstack/Server/FastCGI.hs.patched	2013-12-30 19:42:47.147349894 -0500
-@@ -19,8 +19,11 @@
- import Data.Char (toLower)
- import Data.List (isPrefixOf)
- import Happstack.Server
--import Happstack.Server.HTTP.Types (Request (..), Version (Version))
-+import Happstack.Server.Types (Request (..), HttpVersion (HttpVersion))
-+import Happstack.Server.Internal.Monads(runServerPartT)
- import Network.CGI.Monad (CGIRequest, cgiVars, cgiRequestBody, cgiGet)
-+import Happstack.Server.Internal.Cookie (parseCookies)
-+import Control.Concurrent.MVar (newMVar, MVar(..))
- import Network.CGI.Protocol (maybeRead)
- import Network.FastCGI
- import qualified Data.ByteString.Lazy as BS
-@@ -57,15 +60,16 @@
- toHappstackRequest :: CGIRequest -> CGI Request
- toHappstackRequest rq = do
-   i <- cgiInputs
-+  b <- cgiBody rq
-   return $ Request { rqMethod  = cgiMethod  rq
-                    , rqPaths   = cgiPaths   rq
-                    , rqUri	   = cgiUri     rq
-                    , rqQuery   = cgiQuery   rq
--                   , rqInputs  = i
-+                   , rqInputsQuery  = i
-                    , rqCookies = cgiCookies rq
-                    , rqVersion = cgiVersion rq
-                    , rqHeaders = cgiHeaders rq
--                   , rqBody    = cgiBody    rq
-+                   , rqBody    = b
-                    , rqPeer    = cgiPeer    rq
-                    }
- 
-@@ -101,7 +105,7 @@
- cgiCookies :: CGIRequest -> [(String, H.Cookie)]
- cgiCookies = map cookieWithName . either (const []) id . parseCookies . str "HTTP_COOKIE"
- 
--cgiVersion :: CGIRequest -> Version
-+cgiVersion :: CGIRequest -> HttpVersion
- cgiVersion = parseProtocol . str "SERVER_PROTOCOL"
- 
- cgiHeaders :: CGIRequest -> Headers
-@@ -111,8 +115,8 @@
-            . M.toList
-            . cgiVars
- 
--cgiBody :: CGIRequest -> RqBody
--cgiBody = Body . cgiRequestBody
-+cgiBody :: CGIRequest -> CGI (MVar RqBody)
-+cgiBody = liftIO . newMVar . Body . cgiRequestBody
- 
- cgiPeer :: CGIRequest -> (String, Int)
- cgiPeer r = (str "REMOTE_ADDR" r, withDef 0 (r ? "REMOTE_PORT" >>= maybeRead)) -- TODO
-@@ -135,10 +139,10 @@
- 
- 
- -- | Parse the HTTP protocol
--parseProtocol :: String -> Version
--parseProtocol "HTTP/0.9" = Version 0 9
--parseProtocol "HTTP/1.0" = Version 1 0
--parseProtocol "HTTP/1.1" = Version 1 1
-+parseProtocol :: String -> HttpVersion
-+parseProtocol "HTTP/0.9" = HttpVersion 0 9
-+parseProtocol "HTTP/1.0" = HttpVersion 1 0
-+parseProtocol "HTTP/1.1" = HttpVersion 1 1
- parseProtocol _          = error "Invalid HTTP Version"
- 
- -- | Gives an input key/value given an input key
-@@ -147,7 +151,7 @@
-   filename    <- getInputFilename k
-   value       <- withDef (BS.empty) <$> getInputFPS k
-   contentType <- withDef ""         <$> getInputContentType k
--  return (k,  Input { inputValue       = value
-+  return (k,  Input { inputValue       = Right value
-                     , inputFilename    = filename
-                     , inputContentType = convertContentType $ parseContentType contentType 
-                     })
-@@ -160,10 +164,7 @@
- 
- -- | Transforms a ServerPartT into a function. This is a copy of simpleHTTP'
- processRequest :: (ToMessage b, Monad m, Functor m) => ServerPartT m b -> Request -> m Response
--processRequest hs req =  (runWebT $ runServerPartT hs req) >>= (return . (maybe standardNotFound id))
--    where
--        standardNotFound = H.setHeader "Content-Type" "text/html" $ toResponse "Not found"
--
-+processRequest = simpleHTTP''
- 
- --------------------------------------------------
- -- Copied straight from Lemmih's old happs-fastcgi
