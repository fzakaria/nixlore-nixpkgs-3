From: "Pascal Wittmann" <mail@pascal-wittmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Move note from COPYING into new file COPYING-NOTICE
Date: Sun, 15 Jul 2018 17:58:34 +0000
Message-ID: <43575.patch.855387eb3b19@nixpkgs.nixlore.dev>
In-Reply-To: <43575@nixpkgs.nixlore.dev>
References: <43575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43575/commits/855387eb3b1936d554ab6951343ab24a9c7ea5b1
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves the note - which says that the license in
COPYING does not apply to packages built by the Nix
Packages Collection and some other files - into a
seperate file COPYING-NOTICE.

This has the advantage that the licence containt in
COPYING can be detected by programs automatically with
high accuracy. GitHub uses such programs to show the
license of projects on their start pages.

This was discussed in issue #25705.
---
 COPYING        | 9 ---------
 COPYING-NOTICE | 6 ++++++
 2 files changed, 6 insertions(+), 9 deletions(-)
 create mode 100644 COPYING-NOTICE

diff --git a/COPYING b/COPYING
index 198597a1b410..7c52fb768978 100644
--- a/COPYING
+++ b/COPYING
@@ -18,12 +18,3 @@ NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE
 LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
 OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
 WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
-
-======================================================================
-
-Note: the license above does not apply to the packages built by the
-Nix Packages collection, merely to the package descriptions (i.e., Nix
-expressions, build scripts, etc.).  It also might not apply to patches
-included in Nixpkgs, which may be derivative works of the packages to
-which they apply.  The aforementioned artifacts are all covered by the
-licenses of the respective packages.
diff --git a/COPYING-NOTICE b/COPYING-NOTICE
new file mode 100644
index 000000000000..6f43205d97ce
--- /dev/null
+++ b/COPYING-NOTICE
@@ -0,0 +1,6 @@
+Note: The license in file COPYING does not apply to the packages built
+by the  Nix Packages  collection, merely  to the  package descriptions
+(i.e., Nix expressions, build scripts,  etc.). It also might not apply
+to patches included  in Nixpkgs, which may be derivative  works of the
+packages to  which they apply.   The aforementioned artifacts  are all
+covered by the licenses of the respective packages.
\ No newline at end of file
