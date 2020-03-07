From: "Shahrukh330" <shahrukh330@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd: Fix login command
Date: Sat, 07 Mar 2020 19:05:56 +0000
Message-ID: <82009.patch.c8a3843f9321@nixpkgs.nixlore.dev>
In-Reply-To: <82009@nixpkgs.nixlore.dev>
References: <82009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82009/commits/c8a3843f9321afbff54ce76f450bf478d448421f
X-GitHub-Login: shahrukh330
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/argocd/default.nix     |  2 +-
 .../cluster/argocd/fix-login-cmd.patch        | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/cluster/argocd/fix-login-cmd.patch

diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
index 7f9ebda93c0a..f591baaeb1fb 100644
--- a/pkgs/applications/networking/cluster/argocd/default.nix
+++ b/pkgs/applications/networking/cluster/argocd/default.nix
@@ -16,7 +16,7 @@ buildGoModule rec {
 
   nativeBuildInputs = [ packr ];
 
-  patches = [ ./use-go-module.patch ];
+  patches = [ ./use-go-module.patch ./fix-login-cmd.patch ];
 
   buildFlagsArray = ''
      -ldflags=
diff --git a/pkgs/applications/networking/cluster/argocd/fix-login-cmd.patch b/pkgs/applications/networking/cluster/argocd/fix-login-cmd.patch
new file mode 100644
index 000000000000..6f348beeaa42
--- /dev/null
+++ b/pkgs/applications/networking/cluster/argocd/fix-login-cmd.patch
@@ -0,0 +1,45 @@
+diff --git a/cmd/argocd/commands/login.go b/cmd/argocd/commands/login.go
+index 98795a70..68591bbe 100644
+--- a/cmd/argocd/commands/login.go
++++ b/cmd/argocd/commands/login.go
+@@ -21,7 +21,6 @@ import (
+ 	settingspkg "github.com/argoproj/argo-cd/pkg/apiclient/settings"
+ 	"github.com/argoproj/argo-cd/util"
+ 	"github.com/argoproj/argo-cd/util/cli"
+-	grpc_util "github.com/argoproj/argo-cd/util/grpc"
+ 	"github.com/argoproj/argo-cd/util/localconfig"
+ 	oidcutil "github.com/argoproj/argo-cd/util/oidc"
+ 	"github.com/argoproj/argo-cd/util/rand"
+@@ -46,23 +45,6 @@ func NewLoginCommand(globalClientOpts *argocdclient.ClientOptions) *cobra.Comman
+ 				os.Exit(1)
+ 			}
+ 			server := args[0]
+-			tlsTestResult, err := grpc_util.TestTLS(server)
+-			errors.CheckError(err)
+-			if !tlsTestResult.TLS {
+-				if !globalClientOpts.PlainText {
+-					if !cli.AskToProceed("WARNING: server is not configured with TLS. Proceed (y/n)? ") {
+-						os.Exit(1)
+-					}
+-					globalClientOpts.PlainText = true
+-				}
+-			} else if tlsTestResult.InsecureErr != nil {
+-				if !globalClientOpts.Insecure {
+-					if !cli.AskToProceed(fmt.Sprintf("WARNING: server certificate had error: %s. Proceed insecurely (y/n)? ", tlsTestResult.InsecureErr)) {
+-						os.Exit(1)
+-					}
+-					globalClientOpts.Insecure = true
+-				}
+-			}
+ 			clientOpts := argocdclient.ClientOptions{
+ 				ConfigPath: "",
+ 				ServerAddr: server,
+@@ -99,7 +81,7 @@ func NewLoginCommand(globalClientOpts *argocdclient.ClientOptions) *cobra.Comman
+ 				SkipClaimsValidation: true,
+ 			}
+ 			claims := jwt.MapClaims{}
+-			_, _, err = parser.ParseUnverified(tokenString, &claims)
++			_, _, err := parser.ParseUnverified(tokenString, &claims)
+ 			errors.CheckError(err)
+ 
+ 			fmt.Printf("'%s' logged in successfully\n", userDisplayName(claims))
