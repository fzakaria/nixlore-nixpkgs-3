From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] google-cloud-cpp: add {pkg,cmake}ConfigModules and tests
Date: Thu, 31 Dec 2026 11:25:43 +0000
Message-ID: <609787.patch.b043ca127af0@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/b043ca127af0d491734e641ec118f25c9f78365b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112543.Ttnl_BO76PlIudylkWT75rocCVyne-9dwIlTMmvdbe0@z>

---
 pkgs/by-name/go/google-cloud-cpp/package.nix | 150 ++++++++++++++++++-
 1 file changed, 147 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-cpp/package.nix b/pkgs/by-name/go/google-cloud-cpp/package.nix
index e2b6c5c6bd14..632ff4a219f1 100644
--- a/pkgs/by-name/go/google-cloud-cpp/package.nix
+++ b/pkgs/by-name/go/google-cloud-cpp/package.nix
@@ -16,6 +16,7 @@
   pkg-config,
   protobuf,
   pkgsBuildHost,
+  testers,
   # default list of APIs: https://github.com/googleapis/google-cloud-cpp/blob/v2.44.0/cmake/GoogleCloudCppFeatures.cmake#L24
   apis ? [ "*" ],
   staticOnly ? stdenv.hostPlatform.isStatic,
@@ -74,14 +75,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     c-ares
+    openssl
+    gbenchmark
+  ];
+
+  propagatedBuildInputs = [
     crc32c
     (curl.override { inherit openssl; })
     grpc
+    gtest
     nlohmann_json
-    openssl
     protobuf
-    gbenchmark
-    gtest
   ];
 
   strictDeps = true;
@@ -160,8 +164,23 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "GOOGLE_CLOUD_CPP_GRPC_PLUGIN_EXECUTABLE" "${lib.getBin pkgsBuildHost.grpc}/bin/grpc_cpp_plugin")
   ];
 
+  preFixup = ''
+    # Unknown CMake command "find_dependency".
+    sed -i -e '/find_dependency(Protobuf CONFIG)/iinclude(CMakeFindDependencyMacro)' \
+      $out/lib/cmake/google_cloud_cpp_googleapis/google_cloud_cpp_googleapis-config.cmake
+  '';
+
   requiredSystemFeatures = [ "big-parallel" ];
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -171,5 +190,130 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/googleapis/google-cloud-cpp/blob/v${finalAttrs.version}/CHANGELOG.md";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ cpcloud ];
+    cmakeConfigModules = [
+      "google_cloud_cpp_bigquery"
+      "google_cloud_cpp_bigquery_mocks"
+      # Missing google_cloud_cpp_opentelemetry CMake config
+      # "google_cloud_cpp_bigtable"
+      # "google_cloud_cpp_bigtable_mocks"
+      "google_cloud_cpp_common"
+      "google_cloud_cpp_googleapis"
+      "google_cloud_cpp_grpc_utils"
+      "google_cloud_cpp_iam"
+      "google_cloud_cpp_iam_mocks"
+      "google_cloud_cpp_iam_v2"
+      "google_cloud_cpp_iam_v3"
+      "google_cloud_cpp_logging"
+      "google_cloud_cpp_logging_mocks"
+      "google_cloud_cpp_logging_type"
+      "google_cloud_cpp_mocks"
+      "google_cloud_cpp_pubsub"
+      "google_cloud_cpp_pubsub_mocks"
+      "google_cloud_cpp_rest_internal"
+      "google_cloud_cpp_rest_protobuf_internal"
+      "google_cloud_cpp_spanner"
+      "google_cloud_cpp_spanner_mocks"
+      "google_cloud_cpp_storage"
+      "google_cloud_cpp_universe_domain"
+    ];
+    pkgConfigModules = [
+      "google_cloud_cpp_api_annotations_protos"
+      "google_cloud_cpp_api_auth_protos"
+      "google_cloud_cpp_api_backend_protos"
+      "google_cloud_cpp_api_billing_protos"
+      "google_cloud_cpp_api_client_protos"
+      "google_cloud_cpp_api_config_change_protos"
+      "google_cloud_cpp_api_consumer_protos"
+      "google_cloud_cpp_api_context_protos"
+      "google_cloud_cpp_api_control_protos"
+      "google_cloud_cpp_api_distribution_protos"
+      "google_cloud_cpp_api_documentation_protos"
+      "google_cloud_cpp_api_endpoint_protos"
+      "google_cloud_cpp_api_error_reason_protos"
+      "google_cloud_cpp_api_field_behavior_protos"
+      "google_cloud_cpp_api_field_info_protos"
+      "google_cloud_cpp_api_http_protos"
+      "google_cloud_cpp_api_httpbody_protos"
+      "google_cloud_cpp_api_label_protos"
+      "google_cloud_cpp_api_launch_stage_protos"
+      "google_cloud_cpp_api_log_protos"
+      "google_cloud_cpp_api_logging_protos"
+      "google_cloud_cpp_api_metric_protos"
+      "google_cloud_cpp_api_monitored_resource_protos"
+      "google_cloud_cpp_api_monitoring_protos"
+      "google_cloud_cpp_api_policy_protos"
+      "google_cloud_cpp_api_quota_protos"
+      "google_cloud_cpp_api_resource_protos"
+      "google_cloud_cpp_api_routing_protos"
+      "google_cloud_cpp_api_service_protos"
+      "google_cloud_cpp_api_source_info_protos"
+      "google_cloud_cpp_api_system_parameter_protos"
+      "google_cloud_cpp_api_usage_protos"
+      "google_cloud_cpp_api_visibility_protos"
+      "google_cloud_cpp_bigquery"
+      "google_cloud_cpp_bigquery_mocks"
+      "google_cloud_cpp_bigquery_protos"
+      "google_cloud_cpp_bigtable"
+      "google_cloud_cpp_bigtable_mocks"
+      "google_cloud_cpp_bigtable_protos"
+      "google_cloud_cpp_cloud_bigquery_protos"
+      "google_cloud_cpp_cloud_common_common_protos"
+      "google_cloud_cpp_cloud_extended_operations_protos"
+      "google_cloud_cpp_cloud_location_locations_protos"
+      "google_cloud_cpp_cloud_orgpolicy_v1_orgpolicy_protos"
+      "google_cloud_cpp_common"
+      "google_cloud_cpp_grpc_utils"
+      "google_cloud_cpp_iam"
+      "google_cloud_cpp_iam_credentials_v1_common_protos"
+      "google_cloud_cpp_iam_credentials_v1_iamcredentials_protos"
+      "google_cloud_cpp_iam_mocks"
+      "google_cloud_cpp_iam_protos"
+      "google_cloud_cpp_iam_v1_iam_policy_protos"
+      "google_cloud_cpp_iam_v1_options_protos"
+      "google_cloud_cpp_iam_v1_policy_protos"
+      "google_cloud_cpp_iam_v1_resource_policy_member_protos"
+      "google_cloud_cpp_iam_v2_protos"
+      "google_cloud_cpp_iam_v3_protos"
+      "google_cloud_cpp_logging"
+      "google_cloud_cpp_logging_mocks"
+      "google_cloud_cpp_logging_protos"
+      "google_cloud_cpp_logging_type_protos"
+      "google_cloud_cpp_logging_type_type_protos"
+      "google_cloud_cpp_longrunning_operations_protos"
+      "google_cloud_cpp_mocks"
+      "google_cloud_cpp_pubsub"
+      "google_cloud_cpp_pubsub_mocks"
+      "google_cloud_cpp_pubsub_protos"
+      "google_cloud_cpp_rest_internal"
+      "google_cloud_cpp_rest_protobuf_internal"
+      "google_cloud_cpp_rpc_code_protos"
+      "google_cloud_cpp_rpc_context_attribute_context_protos"
+      "google_cloud_cpp_rpc_error_details_protos"
+      "google_cloud_cpp_rpc_status_protos"
+      "google_cloud_cpp_spanner"
+      "google_cloud_cpp_spanner_mocks"
+      "google_cloud_cpp_spanner_protos"
+      "google_cloud_cpp_storage"
+      "google_cloud_cpp_type_calendar_period_protos"
+      "google_cloud_cpp_type_color_protos"
+      "google_cloud_cpp_type_date_protos"
+      "google_cloud_cpp_type_datetime_protos"
+      "google_cloud_cpp_type_dayofweek_protos"
+      "google_cloud_cpp_type_decimal_protos"
+      "google_cloud_cpp_type_expr_protos"
+      "google_cloud_cpp_type_fraction_protos"
+      "google_cloud_cpp_type_interval_protos"
+      "google_cloud_cpp_type_latlng_protos"
+      "google_cloud_cpp_type_localized_text_protos"
+      "google_cloud_cpp_type_money_protos"
+      "google_cloud_cpp_type_month_protos"
+      "google_cloud_cpp_type_phone_number_protos"
+      "google_cloud_cpp_type_postal_address_protos"
+      "google_cloud_cpp_type_quaternion_protos"
+      "google_cloud_cpp_type_timeofday_protos"
+      "google_cloud_cpp_universe_domain"
+      "googleapis"
+    ];
+
   };
 })
