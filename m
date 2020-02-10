From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] openmpi: Add libfabric, pmix and ucx
Date: Mon, 10 Feb 2020 22:31:15 +0000
Message-ID: <79771.patch.8d38814c1261@nixpkgs.nixlore.dev>
In-Reply-To: <79771@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771/commits/8d38814c126120f4b4c03c191da36f0837cd04b0
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/openmpi/default.nix |  31 +-
 .../libraries/openmpi/ucx-1.7.patch           | 139 +++++++++
 .../libraries/openmpi/ucx-1.8.patch           | 267 ++++++++++++++++++
 3 files changed, 431 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/libraries/openmpi/ucx-1.7.patch
 create mode 100644 pkgs/development/libraries/openmpi/ucx-1.8.patch

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index 5996dda1e74e..2114b1a60be4 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchpatch, gfortran, perl, libnl
+{ stdenv, fetchurl, fetchpatch, gfortran, perl, libnl, libfabric, pmix, ucx
 , rdma-core, zlib, numactl, libevent, hwloc, pkgsTargetTarget, symlinkJoin
 
 # Enable CUDA support
@@ -7,6 +7,9 @@
 # Enable the Sun Grid Engine bindings
 , enableSGE ? false
 
+# Enable the SLURM bindings
+, enableSLURM ? false
+
 # Pass PATH/LD_LIBRARY_PATH to point to current mpirun by default
 , enablePrefix ? false
 }:
@@ -20,6 +23,7 @@ let
     name = "${cudatoolkit.name}-unsplit";
     paths = [ cudatoolkit.out cudatoolkit.lib ];
   };
+
 in stdenv.mkDerivation rec {
   pname = "openmpi";
   inherit version;
@@ -29,6 +33,14 @@ in stdenv.mkDerivation rec {
     sha256 = "0ms0zvyxyy3pnx9qwib6zaljyp2b3ixny64xvq3czv3jpr8zf2wh";
   };
 
+  # TODO: Remove these, when a new release gets out
+  # https://github.com/open-mpi/ompi/commit/526775dfd7ad75c308532784de4fb3ffed25458f.patch
+  # https://github.com/open-mpi/ompi/commit/a3026c016a6a8be379f62585b6ddc070175c8106.patch
+  patches = [
+    ./ucx-1.8.patch
+    ./ucx-1.7.patch
+  ];
+
   postPatch = ''
     patchShebangs ./
 
@@ -40,7 +52,7 @@ in stdenv.mkDerivation rec {
     find -name "Makefile.in" -exec sed -i "s/\`date\`/$ts/" \{} \;
   '';
 
-  buildInputs = with stdenv; [ gfortran zlib ]
+  buildInputs = with stdenv; [ gfortran zlib libfabric pmix ucx ]
     ++ lib.optionals isLinux [ libnl numactl ]
     ++ lib.optionals cudaSupport [ cudatoolkit ]
     ++ [ libevent hwloc ]
@@ -48,13 +60,20 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ perl ];
 
-  configureFlags = with stdenv; lib.optional (!cudaSupport) "--disable-mca-dso"
+  configureFlags = with stdenv; [
+    "--with-cma"
+    "--with-hwloc=${hwloc.dev}"
+    "--with-ofi=${libfabric}"
+    "--with-pmi=${pmix}"
+    "--with-pmix=${pmix} --enable-install-libpmix"
+    "--with-verbs=${rdma-core}"
+    "--with-ucx=${ucx}"
+    ]
+    ++ lib.optional (!cudaSupport) "--disable-mca-dso"
     ++ lib.optional isLinux  "--with-libnl=${libnl.dev}"
     ++ lib.optional enableSGE "--with-sge"
+    ++ lib.optional enableSLURM "--with-slurm"
     ++ lib.optional enablePrefix "--enable-mpirun-prefix-by-default"
-    # TODO: add UCX support, which is recommended to use with cuda for the most robust OpenMPI build
-    # https://github.com/openucx/ucx
-    # https://www.open-mpi.org/faq/?category=buildcuda
     ++ lib.optionals cudaSupport [ "--with-cuda=${cudatoolkit_joined}" "--enable-dlopen" ]
     ;
 
diff --git a/pkgs/development/libraries/openmpi/ucx-1.7.patch b/pkgs/development/libraries/openmpi/ucx-1.7.patch
new file mode 100644
index 000000000000..bd5c588ce5c7
--- /dev/null
+++ b/pkgs/development/libraries/openmpi/ucx-1.7.patch
@@ -0,0 +1,139 @@
+From a3026c016a6a8be379f62585b6ddc070175c8106 Mon Sep 17 00:00:00 2001
+From: Nathan Hjelm <hjelmn@google.com>
+Date: Tue, 5 Nov 2019 12:52:42 -0800
+Subject: [PATCH] btl/uct: fix compilation for UCX 1.7.0
+
+Ref #7128
+
+Signed-off-by: Nathan Hjelm <hjelmn@google.com>
+---
+ opal/mca/btl/uct/btl_uct.h           |  3 ++-
+ opal/mca/btl/uct/btl_uct_component.c | 14 +++++++-------
+ opal/mca/btl/uct/btl_uct_rdma.h      |  4 ++--
+ opal/mca/btl/uct/btl_uct_tl.c        |  2 +-
+ 4 files changed, 12 insertions(+), 11 deletions(-)
+
+diff --git a/opal/mca/btl/uct/btl_uct.h b/opal/mca/btl/uct/btl_uct.h
+index 73640103c07..0e4ec9a9498 100644
+--- a/opal/mca/btl/uct/btl_uct.h
++++ b/opal/mca/btl/uct/btl_uct.h
+@@ -12,6 +12,7 @@
+  *                         All rights reserved.
+  * Copyright (c) 2015-2018 Los Alamos National Security, LLC. All rights
+  *                         reserved.
++ * Copyright (c) 2019      Google, LLC. All rights reserved.
+  * $COPYRIGHT$
+  *
+  * Additional copyrights may follow
+@@ -85,7 +86,7 @@ struct mca_btl_uct_module_t {
+     /** array containing the am_tl and rdma_tl */
+     mca_btl_uct_tl_t *comm_tls[2];
+ 
+-#if UCT_API > UCT_VERSION(1, 7)
++#if UCT_API >= UCT_VERSION(1, 7)
+     uct_component_h uct_component;
+ #endif
+ 
+diff --git a/opal/mca/btl/uct/btl_uct_component.c b/opal/mca/btl/uct/btl_uct_component.c
+index a4073208f8d..5088ad67e5a 100644
+--- a/opal/mca/btl/uct/btl_uct_component.c
++++ b/opal/mca/btl/uct/btl_uct_component.c
+@@ -316,7 +316,7 @@ ucs_status_t mca_btl_uct_am_handler (void *arg, void *data, size_t length, unsig
+     return UCS_OK;
+ }
+ 
+-#if UCT_API > UCT_VERSION(1, 7)
++#if UCT_API >= UCT_VERSION(1, 7)
+ static int mca_btl_uct_component_process_uct_md (uct_component_h component, uct_md_resource_desc_t *md_desc,
+                                                  char **allowed_ifaces)
+ #else
+@@ -356,7 +356,7 @@ static int mca_btl_uct_component_process_uct_md (uct_md_resource_desc_t *md_desc
+     md = OBJ_NEW(mca_btl_uct_md_t);
+ 
+ 
+-#if UCT_API > UCT_VERSION(1, 7)
++#if UCT_API >= UCT_VERSION(1, 7)
+     uct_md_config_read (component, NULL, NULL, &uct_config);
+     uct_md_open (component, md_desc->md_name, uct_config, &md->uct_md);
+ #else
+@@ -388,7 +388,7 @@ static int mca_btl_uct_component_process_uct_md (uct_md_resource_desc_t *md_desc
+         return OPAL_ERR_NOT_AVAILABLE;
+     }
+ 
+-#if UCT_API > UCT_VERSION(1, 7)
++#if UCT_API >= UCT_VERSION(1, 7)
+     module->uct_component = component;
+ #endif
+ 
+@@ -417,7 +417,7 @@ static int mca_btl_uct_component_process_uct_md (uct_md_resource_desc_t *md_desc
+     return OPAL_SUCCESS;
+ }
+ 
+-#if UCT_API > UCT_VERSION(1, 7)
++#if UCT_API >= UCT_VERSION(1, 7)
+ static int mca_btl_uct_component_process_uct_component (uct_component_h component, char **allowed_ifaces)
+ {
+     uct_component_attr_t attr = {.field_mask = UCT_COMPONENT_ATTR_FIELD_NAME |
+@@ -451,7 +451,7 @@ static int mca_btl_uct_component_process_uct_component (uct_component_h componen
+ 
+     return OPAL_SUCCESS;
+ }
+-#endif /* UCT_API > UCT_VERSION(1, 7) */
++#endif /* UCT_API >= UCT_VERSION(1, 7) */
+ 
+ /*
+  *  UCT component initialization:
+@@ -487,7 +487,7 @@ static mca_btl_base_module_t **mca_btl_uct_component_init (int *num_btl_modules,
+ 
+     mca_btl_uct_component.module_count = 0;
+ 
+-#if UCT_API > UCT_VERSION(1, 7)
++#if UCT_API >= UCT_VERSION(1, 7)
+     uct_component_h *components;
+     unsigned num_components;
+ 
+@@ -521,7 +521,7 @@ static mca_btl_base_module_t **mca_btl_uct_component_init (int *num_btl_modules,
+ 
+     uct_release_md_resource_list (resources);
+ 
+-#endif /* UCT_API > UCT_VERSION(1, 7) */
++#endif /* UCT_API >= UCT_VERSION(1, 7) */
+ 
+     opal_argv_free (allowed_ifaces);
+     mca_btl_uct_modex_send ();
+diff --git a/opal/mca/btl/uct/btl_uct_rdma.h b/opal/mca/btl/uct/btl_uct_rdma.h
+index 609fec91f52..ab790371afe 100644
+--- a/opal/mca/btl/uct/btl_uct_rdma.h
++++ b/opal/mca/btl/uct/btl_uct_rdma.h
+@@ -55,7 +55,7 @@ static inline int mca_btl_uct_get_rkey (mca_btl_uct_module_t *module,
+         return rc;
+     }
+ 
+-#if UCT_API > UCT_VERSION(1, 7)
++#if UCT_API >= UCT_VERSION(1, 7)
+     ucs_status = uct_rkey_unpack (module->uct_component, (void *) remote_handle, rkey);
+ #else
+     ucs_status = uct_rkey_unpack ((void *) remote_handle, rkey);
+@@ -65,7 +65,7 @@ static inline int mca_btl_uct_get_rkey (mca_btl_uct_module_t *module,
+ 
+ static inline void mca_btl_uct_rkey_release (mca_btl_uct_module_t *uct_btl, uct_rkey_bundle_t *rkey)
+ {
+-#if UCT_API > UCT_VERSION(1, 7)
++#if UCT_API >= UCT_VERSION(1, 7)
+     uct_rkey_release (uct_btl->uct_component, rkey);
+ #else
+     (void) uct_btl;
+diff --git a/opal/mca/btl/uct/btl_uct_tl.c b/opal/mca/btl/uct/btl_uct_tl.c
+index 7d5d519abbc..502fbba7567 100644
+--- a/opal/mca/btl/uct/btl_uct_tl.c
++++ b/opal/mca/btl/uct/btl_uct_tl.c
+@@ -522,7 +522,7 @@ static int mca_btl_uct_evaluate_tl (mca_btl_uct_module_t *module, mca_btl_uct_tl
+ 	 * come up with a better estimate. */
+ 
+ 	/* UCT bandwidth is in bytes/sec, BTL is in MB/sec */
+-#if UCT_API > UCT_VERSION(1, 7)
++#if UCT_API >= UCT_VERSION(1, 7)
+ 	module->super.btl_bandwidth = (uint32_t) ((MCA_BTL_UCT_TL_ATTR(tl, 0).bandwidth.dedicated +
+                                                    MCA_BTL_UCT_TL_ATTR(tl, 0).bandwidth.shared /
+                                                    (opal_process_info.num_local_peers + 1)) / 1048576.0);
+
diff --git a/pkgs/development/libraries/openmpi/ucx-1.8.patch b/pkgs/development/libraries/openmpi/ucx-1.8.patch
new file mode 100644
index 000000000000..748ab2ece2e8
--- /dev/null
+++ b/pkgs/development/libraries/openmpi/ucx-1.8.patch
@@ -0,0 +1,267 @@
+From 526775dfd7ad75c308532784de4fb3ffed25458f Mon Sep 17 00:00:00 2001
+From: Nathan Hjelm <hjelmn@google.com>
+Date: Thu, 26 Sep 2019 08:57:00 -0700
+Subject: [PATCH] btl/uct: add support for OpenUCX v1.8 API changes
+
+OpenUCX broke the UCT API again in v1.8. This commit updates
+btl/uct to fix compilation with current OpenUCX master
+(future v1.8). Further changes will likely be needed for
+the final release.
+
+Signed-off-by: Nathan Hjelm <hjelmn@google.com>
+---
+ opal/mca/btl/uct/btl_uct.h           |  4 ++
+ opal/mca/btl/uct/btl_uct_amo.c       |  4 +-
+ opal/mca/btl/uct/btl_uct_component.c | 82 +++++++++++++++++++++++++++-
+ opal/mca/btl/uct/btl_uct_rdma.c      |  4 +-
+ opal/mca/btl/uct/btl_uct_rdma.h      | 14 +++++
+ opal/mca/btl/uct/btl_uct_tl.c        |  6 ++
+ 6 files changed, 107 insertions(+), 7 deletions(-)
+
+diff --git a/opal/mca/btl/uct/btl_uct.h b/opal/mca/btl/uct/btl_uct.h
+index 38756794430..73640103c07 100644
+--- a/opal/mca/btl/uct/btl_uct.h
++++ b/opal/mca/btl/uct/btl_uct.h
+@@ -85,6 +85,10 @@ struct mca_btl_uct_module_t {
+     /** array containing the am_tl and rdma_tl */
+     mca_btl_uct_tl_t *comm_tls[2];
+ 
++#if UCT_API > UCT_VERSION(1, 7)
++    uct_component_h uct_component;
++#endif
++
+     /** registration cache */
+     mca_rcache_base_module_t *rcache;
+ 
+diff --git a/opal/mca/btl/uct/btl_uct_amo.c b/opal/mca/btl/uct/btl_uct_amo.c
+index f7d02326884..72398ce7369 100644
+--- a/opal/mca/btl/uct/btl_uct_amo.c
++++ b/opal/mca/btl/uct/btl_uct_amo.c
+@@ -110,7 +110,7 @@ int mca_btl_uct_afop (struct mca_btl_base_module_t *btl, struct mca_btl_base_end
+         mca_btl_uct_uct_completion_release (comp);
+     }
+ 
+-    uct_rkey_release (&rkey);
++    mca_btl_uct_rkey_release (uct_btl, &rkey);
+ 
+     return rc;
+ }
+@@ -184,7 +184,7 @@ int mca_btl_uct_acswap (struct mca_btl_base_module_t *btl, struct mca_btl_base_e
+         mca_btl_uct_uct_completion_release (comp);
+     }
+ 
+-    uct_rkey_release (&rkey);
++    mca_btl_uct_rkey_release (uct_btl, &rkey);
+ 
+     return rc;
+ }
+diff --git a/opal/mca/btl/uct/btl_uct_component.c b/opal/mca/btl/uct/btl_uct_component.c
+index 830c262325d..a4073208f8d 100644
+--- a/opal/mca/btl/uct/btl_uct_component.c
++++ b/opal/mca/btl/uct/btl_uct_component.c
+@@ -316,7 +316,12 @@ ucs_status_t mca_btl_uct_am_handler (void *arg, void *data, size_t length, unsig
+     return UCS_OK;
+ }
+ 
++#if UCT_API > UCT_VERSION(1, 7)
++static int mca_btl_uct_component_process_uct_md (uct_component_h component, uct_md_resource_desc_t *md_desc,
++                                                 char **allowed_ifaces)
++#else
+ static int mca_btl_uct_component_process_uct_md (uct_md_resource_desc_t *md_desc, char **allowed_ifaces)
++#endif
+ {
+     mca_rcache_base_resources_t rcache_resources;
+     uct_tl_resource_desc_t *tl_desc;
+@@ -350,8 +355,14 @@ static int mca_btl_uct_component_process_uct_md (uct_md_resource_desc_t *md_desc
+ 
+     md = OBJ_NEW(mca_btl_uct_md_t);
+ 
++
++#if UCT_API > UCT_VERSION(1, 7)
++    uct_md_config_read (component, NULL, NULL, &uct_config);
++    uct_md_open (component, md_desc->md_name, uct_config, &md->uct_md);
++#else
+     uct_md_config_read (md_desc->md_name, NULL, NULL, &uct_config);
+     uct_md_open (md_desc->md_name, uct_config, &md->uct_md);
++#endif
+     uct_config_release (uct_config);
+ 
+     uct_md_query (md->uct_md, &md_attr);
+@@ -377,6 +388,10 @@ static int mca_btl_uct_component_process_uct_md (uct_md_resource_desc_t *md_desc
+         return OPAL_ERR_NOT_AVAILABLE;
+     }
+ 
++#if UCT_API > UCT_VERSION(1, 7)
++    module->uct_component = component;
++#endif
++
+     mca_btl_uct_component.modules[mca_btl_uct_component.module_count++] = module;
+ 
+     /* NTH: a registration cache shouldn't be necessary when using UCT but there are measurable
+@@ -402,6 +417,42 @@ static int mca_btl_uct_component_process_uct_md (uct_md_resource_desc_t *md_desc
+     return OPAL_SUCCESS;
+ }
+ 
++#if UCT_API > UCT_VERSION(1, 7)
++static int mca_btl_uct_component_process_uct_component (uct_component_h component, char **allowed_ifaces)
++{
++    uct_component_attr_t attr = {.field_mask = UCT_COMPONENT_ATTR_FIELD_NAME |
++                                 UCT_COMPONENT_ATTR_FIELD_MD_RESOURCE_COUNT};
++    ucs_status_t ucs_status;
++    int rc;
++
++    ucs_status = uct_component_query (component, &attr);
++    if (UCS_OK != ucs_status) {
++        return OPAL_ERROR;
++    }
++
++    BTL_VERBOSE(("processing uct component %s", attr.name));
++
++    attr.md_resources = calloc (attr.md_resource_count, sizeof (*attr.md_resources));
++    attr.field_mask |= UCT_COMPONENT_ATTR_FIELD_MD_RESOURCES;
++    ucs_status = uct_component_query (component, &attr);
++    if (UCS_OK != ucs_status) {
++        return OPAL_ERROR;
++    }
++
++    for (int i = 0 ; i < attr.md_resource_count ; ++i) {
++        rc = mca_btl_uct_component_process_uct_md (component, attr.md_resources + i,
++                                                   allowed_ifaces);
++        if (OPAL_SUCCESS != rc) {
++            break;
++        }
++    }
++
++    free (attr.md_resources);
++
++    return OPAL_SUCCESS;
++}
++#endif /* UCT_API > UCT_VERSION(1, 7) */
++
+ /*
+  *  UCT component initialization:
+  *  (1) read interface list from kernel and compare against component parameters
+@@ -417,6 +468,7 @@ static mca_btl_base_module_t **mca_btl_uct_component_init (int *num_btl_modules,
+     struct mca_btl_base_module_t **base_modules;
+     uct_md_resource_desc_t *resources;
+     unsigned resource_count;
++    ucs_status_t ucs_status;
+     char **allowed_ifaces;
+     int rc;
+ 
+@@ -433,10 +485,32 @@ static mca_btl_base_module_t **mca_btl_uct_component_init (int *num_btl_modules,
+         return NULL;
+     }
+ 
+-    uct_query_md_resources (&resources, &resource_count);
+-
+     mca_btl_uct_component.module_count = 0;
+ 
++#if UCT_API > UCT_VERSION(1, 7)
++    uct_component_h *components;
++    unsigned num_components;
++
++    ucs_status = uct_query_components(&components, &num_components);
++    if (UCS_OK != ucs_status) {
++        BTL_ERROR(("could not query UCT components"));
++        return NULL;
++    }
++
++    /* generate all suitable btl modules */
++    for (unsigned i = 0 ; i < num_components ; ++i) {
++        rc = mca_btl_uct_component_process_uct_component (components[i], allowed_ifaces);
++        if (OPAL_SUCCESS != rc) {
++            break;
++        }
++    }
++
++    uct_release_component_list (components);
++
++#else /* UCT 1.6 and older */
++
++    uct_query_md_resources (&resources, &resource_count);
++
+     /* generate all suitable btl modules */
+     for (unsigned i = 0 ; i < resource_count ; ++i) {
+         rc = mca_btl_uct_component_process_uct_md (resources + i, allowed_ifaces);
+@@ -445,9 +519,11 @@ static mca_btl_base_module_t **mca_btl_uct_component_init (int *num_btl_modules,
+         }
+     }
+ 
+-    opal_argv_free (allowed_ifaces);
+     uct_release_md_resource_list (resources);
+ 
++#endif /* UCT_API > UCT_VERSION(1, 7) */
++
++    opal_argv_free (allowed_ifaces);
+     mca_btl_uct_modex_send ();
+ 
+     /* pass module array back to caller */
+diff --git a/opal/mca/btl/uct/btl_uct_rdma.c b/opal/mca/btl/uct/btl_uct_rdma.c
+index 2d2d1c3f04b..9ee9530f260 100644
+--- a/opal/mca/btl/uct/btl_uct_rdma.c
++++ b/opal/mca/btl/uct/btl_uct_rdma.c
+@@ -132,7 +132,7 @@ int mca_btl_uct_get (mca_btl_base_module_t *btl, mca_btl_base_endpoint_t *endpoi
+ 
+     BTL_VERBOSE(("get issued. status = %d", ucs_status));
+ 
+-    uct_rkey_release (&rkey);
++    mca_btl_uct_rkey_release (uct_btl, &rkey);
+ 
+     return OPAL_LIKELY(UCS_OK == ucs_status) ? OPAL_SUCCESS : OPAL_ERR_RESOURCE_BUSY;
+ }
+@@ -237,7 +237,7 @@ int mca_btl_uct_put (mca_btl_base_module_t *btl, mca_btl_base_endpoint_t *endpoi
+         mca_btl_uct_uct_completion_release (comp);
+     }
+ 
+-    uct_rkey_release (&rkey);
++    mca_btl_uct_rkey_release (uct_btl, &rkey);
+ 
+     return OPAL_LIKELY(UCS_OK == ucs_status) ? OPAL_SUCCESS : OPAL_ERR_RESOURCE_BUSY;
+ }
+diff --git a/opal/mca/btl/uct/btl_uct_rdma.h b/opal/mca/btl/uct/btl_uct_rdma.h
+index e9b0d6b19dc..609fec91f52 100644
+--- a/opal/mca/btl/uct/btl_uct_rdma.h
++++ b/opal/mca/btl/uct/btl_uct_rdma.h
+@@ -55,8 +55,22 @@ static inline int mca_btl_uct_get_rkey (mca_btl_uct_module_t *module,
+         return rc;
+     }
+ 
++#if UCT_API > UCT_VERSION(1, 7)
++    ucs_status = uct_rkey_unpack (module->uct_component, (void *) remote_handle, rkey);
++#else
+     ucs_status = uct_rkey_unpack ((void *) remote_handle, rkey);
++#endif
+     return (UCS_OK == ucs_status) ? OPAL_SUCCESS : OPAL_ERROR;
+ }
+ 
++static inline void mca_btl_uct_rkey_release (mca_btl_uct_module_t *uct_btl, uct_rkey_bundle_t *rkey)
++{
++#if UCT_API > UCT_VERSION(1, 7)
++    uct_rkey_release (uct_btl->uct_component, rkey);
++#else
++    (void) uct_btl;
++    uct_rkey_release (rkey);
++#endif
++}
++
+ #endif /* !defined(BTL_UCT_RDMA_H) */
+diff --git a/opal/mca/btl/uct/btl_uct_tl.c b/opal/mca/btl/uct/btl_uct_tl.c
+index a711a41ce99..dcf00f23524 100644
+--- a/opal/mca/btl/uct/btl_uct_tl.c
++++ b/opal/mca/btl/uct/btl_uct_tl.c
+@@ -516,7 +516,13 @@ static int mca_btl_uct_evaluate_tl (mca_btl_uct_module_t *module, mca_btl_uct_tl
+ 	 * come up with a better estimate. */
+ 
+ 	/* UCT bandwidth is in bytes/sec, BTL is in MB/sec */
++#if UCT_API > UCT_VERSION(1, 7)
++	module->super.btl_bandwidth = (uint32_t) ((MCA_BTL_UCT_TL_ATTR(tl, 0).bandwidth.dedicated +
++                                                   MCA_BTL_UCT_TL_ATTR(tl, 0).bandwidth.shared /
++                                                   (opal_process_info.num_local_peers + 1)) / 1048576.0);
++#else
+ 	module->super.btl_bandwidth = (uint32_t) (MCA_BTL_UCT_TL_ATTR(tl, 0).bandwidth / 1048576.0);
++#endif
+ 	/* TODO -- figure out how to translate UCT latency to us */
+ 	module->super.btl_latency = 1;
+     }
+
