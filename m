From: "Nikolaos Karaolidis" <nick@karaolidis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] sonarr: skip certificate tests blocked by the darwin sandbox
Date: Sat, 26 Dec 2026 20:31:42 +0000
Message-ID: <607759.patch.b3632cf162f6@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/b3632cf162f6e6633f9ddfb60410c5dfc456b071
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #599199

Signed-off-by: Nikolaos Karaolidis <nick@karaolidis.com>
---
 pkgs/by-name/so/sonarr/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index 4b49584ac1fa..fa749b52c90b 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -190,6 +190,16 @@ buildDotnetModule {
     # fails to start test dummy because it cannot locate .NET runtime for some reason
     "NzbDrone.Common.Test.ProcessProviderFixture.Should_be_able_to_start_process"
     "NzbDrone.Common.Test.ProcessProviderFixture.kill_all_should_kill_all_process_with_name"
+  ]
+  ++ lib.optionals stdenvNoCC.buildPlatform.isDarwin [
+    # checks certificates through trustd, which is blocked in the sandbox
+    "NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pem_certificate"
+    "NzbDrone.Api.Test.Http.Validation.CertificateValidatorTests.validate_passes_for_valid_pkcs12_certificate"
+    "NzbDrone.Common.Test.Http.SslCertificateLoaderFixture.loadCertificateContext_includes_intermediate_in_chain"
+    "NzbDrone.Common.Test.Http.SslCertificateLoaderFixture.loadCertificateContext_loads_pem_chain_with_intermediate"
+    "NzbDrone.Common.Test.Http.SslCertificateLoaderFixture.loadCertificateContext_loads_pem_with_separate_key"
+    "NzbDrone.Common.Test.Http.SslCertificateLoaderFixture.loadCertificateContext_loads_pkcs12"
+    "NzbDrone.Common.Test.Http.SslCertificateLoaderFixture.loadCertificateContext_removes_duplicate_leaf_from_chain"
   ];
 
   passthru = {
