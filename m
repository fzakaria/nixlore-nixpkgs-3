From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (discussion) gnunet package: uncontrolled patching of localhost to 127.0.0.1 has sideeffects
Date: Wed, 20 Nov 2019 12:17:05 +0000
Message-ID: <73793.c555979467@nixpkgs.nixlore.dev>
In-Reply-To: <73793@nixpkgs.nixlore.dev>
References: <73793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73793#issuecomment-555979467
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the contents of `test-suite.log` files:

```
===========================================
   gnunet 0.11.6: contrib/test-suite.log
===========================================

# TOTAL: 1
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_gnunet_prefix
========================

Failed to access `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/../share/gnunet/config.d': No such file or directory
Check that you did run `make install' and that GNUNET_PREFIX='/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6' is the correct prefix.
Testcases will not work!
FAIL test_gnunet_prefix (exit status: 2)

=========================================================
   gnunet 0.11.6: src/integration-tests/test-suite.log
=========================================================

# TOTAL: 0
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

=================================================
   gnunet 0.11.6: src/datastore/test-suite.log
=================================================

# TOTAL: 8
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  5
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_datastore_api_heap
=============================

Failed to load configuration test_datastore_api_data_heap.conf
FAIL test_datastore_api_heap (exit status: 1)

FAIL: test_datastore_api_management_heap
========================================

Failed to load configuration test_datastore_api_data_heap.conf
FAIL test_datastore_api_management_heap (exit status: 1)

FAIL: perf_datastore_api_heap
=============================

Nov 20 12:08:04-729281 testing-api-51117 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL perf_datastore_api_heap (exit status: 1)

FAIL: test_datastore_api_sqlite
===============================

Failed to load configuration test_datastore_api_data_sqlite.conf
FAIL test_datastore_api_sqlite (exit status: 1)

FAIL: test_datastore_api_management_sqlite
==========================================

Failed to load configuration test_datastore_api_data_sqlite.conf
FAIL test_datastore_api_management_sqlite (exit status: 1)

===========================================
   gnunet 0.11.6: src/set/test-suite.log
===========================================

# TOTAL: 4
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  4
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_set_api
==================

Nov 20 12:10:45-977875 testing-api-15436 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_set_api (exit status: 1)

FAIL: test_set_union_result_symmetric
=====================================

Nov 20 12:10:46-142973 testing-api-15468 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_set_union_result_symmetric (exit status: 1)

FAIL: test_set_intersection_result_full
=======================================

Nov 20 12:10:46-307653 testing-api-15500 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_set_intersection_result_full (exit status: 1)

FAIL: test_set_union_copy
=========================

Nov 20 12:10:46-472751 testing-api-15532 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:10:46-472837 test_set_union_copy-15532 ERROR failed to start testing peer
FAIL test_set_union_copy (exit status: 1)

================================================
   gnunet 0.11.6: src/topology/test-suite.log
================================================

# TOTAL: 1
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_gnunet_daemon_topology
=================================

Nov 20 12:09:46-275543 util-disk-4147 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:46-275592 test-gnunet-daemon-topology-4147 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/topology/test_gnunet_daemon_topology_data.conf', exit ...
FAIL test_gnunet_daemon_topology (exit status: 1)

================================================
   gnunet 0.11.6: src/template/test-suite.log
================================================

# TOTAL: 1
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

==========================================
   gnunet 0.11.6: src/sq/test-suite.log
==========================================

# TOTAL: 1
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

===========================================
   gnunet 0.11.6: src/nse/test-suite.log
===========================================

# TOTAL: 2
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_nse_api
==================

Nov 20 12:09:37-748044 testing-api-2703 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_nse_api (exit status: 1)

============================================
   gnunet 0.11.6: src/core/test-suite.log
============================================

# TOTAL: 7
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  7
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_core_api_start_only
==============================

Nov 20 12:09:03-773487 util-disk-62739 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:03-773540 test-core-api-start-only-62739 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/core/test_core_api_data.conf', exit ...
FAIL test_core_api_start_only (exit status: 139)

FAIL: test_core_api
===================

Nov 20 12:09:04-272185 util-disk-62771 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:04-272240 test-core-api-62771 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/core/test_core_api_data.conf', exit ...
FAIL test_core_api (exit status: 139)

FAIL: test_core_api_reliability
===============================

Nov 20 12:09:04-834604 util-disk-62803 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:04-834662 test-core-api-reliability-62803 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/core/test_core_api_data.conf', exit ...
FAIL test_core_api_reliability (exit status: 139)

FAIL: test_core_quota_compliance_symmetric
==========================================

Nov 20 12:09:05-370972 util-disk-62835 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:05-371025 test-core-quota-compliance-62835 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/core/test_core_api_data.conf', exit ...
FAIL test_core_quota_compliance_symmetric (exit status: 139)

FAIL: test_core_quota_compliance_asymmetric_send_limited
========================================================

Nov 20 12:09:05-892799 util-disk-62867 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:05-892848 test-core-quota-compliance-62867 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/core/test_core_api_data.conf', exit ...
FAIL test_core_quota_compliance_asymmetric_send_limited (exit status: 139)

FAIL: test_core_quota_compliance_asymmetric_recv_limited
========================================================

Nov 20 12:09:06-437054 util-disk-62899 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:06-437103 test-core-quota-compliance-62899 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/core/test_core_api_data.conf', exit ...
FAIL test_core_quota_compliance_asymmetric_recv_limited (exit status: 139)

FAIL: test_core_api_send_to_self
================================

Nov 20 12:09:06-963046 testing-api-62931 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_core_api_send_to_self (exit status: 1)

================================================
   gnunet 0.11.6: src/hostlist/test-suite.log
================================================

# TOTAL: 3
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  3
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_gnunet_daemon_hostlist
=================================

Nov 20 12:09:44-920135 test-gnunet-daemon-hostlist-3891 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/hostlist/test_gnunet_daemon_hostlist_data.conf', exit ...
FAIL test_gnunet_daemon_hostlist (exit status: 1)

FAIL: test_gnunet_daemon_hostlist_reconnect
===========================================

Nov 20 12:09:45-085358 test-gnunet-daemon-hostlist-3923 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/hostlist/test_gnunet_daemon_hostlist_data.conf', exit ...
FAIL test_gnunet_daemon_hostlist_reconnect (exit status: 1)

FAIL: test_gnunet_daemon_hostlist_learning
==========================================

Nov 20 12:09:45-253569 test-gnunet-daemon-hostlist-learning-3955 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/hostlist/learning_data.conf', exit ...
Nov 20 12:09:45-253619 test-gnunet-daemon-hostlist-learning-3955 ERROR Learning peer did not receive advertisement from server
Nov 20 12:09:45-253626 test-gnunet-daemon-hostlist-learning-3955 ERROR Advertised hostlist was not saved in datastore
Nov 20 12:09:45-253632 test-gnunet-daemon-hostlist-learning-3955 ERROR Advertised hostlist could not be downloaded from server
Nov 20 12:09:45-253637 test-gnunet-daemon-hostlist-learning-3955 ERROR Advertised was not sent from server to client
FAIL test_gnunet_daemon_hostlist_learning (exit status: 1)

===============================================
   gnunet 0.11.6: src/testbed/test-suite.log
===============================================

# TOTAL: 28
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  28
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_testbed_api
======================

Nov 20 12:09:27-567181 util-disk-554 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:27-567233 test_testbed_api-554 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api.conf', exit ...
FAIL test_testbed_api (exit status: 1)

FAIL: test_testbed_api_sd
=========================

Nov 20 12:09:27-733981 util-disk-586 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:27-734038 test_testbed_api_sd-586 ERROR Unreadable or malformed configuration, exit ...
FAIL test_testbed_api_sd (exit status: 1)

FAIL: test_testbed_api_operations
=================================

Nov 20 12:09:27-899890 util-disk-618 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:27-899945 test_testbed_api_operations-618 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api.conf', exit ...
FAIL test_testbed_api_operations (exit status: 1)

FAIL: test_testbed_api_hosts
============================

Nov 20 12:09:28-066516 util-disk-650 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:28-066573 test_testbed_api_hosts-650 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api.conf', exit ...
FAIL test_testbed_api_hosts (exit status: 1)

FAIL: test_gnunet_helper_testbed
================================

Nov 20 12:09:28-232350 util-disk-682 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:28-232397 test_gnunet_helper_testbed-682 ERROR Unreadable or malformed configuration, exit ...
FAIL test_gnunet_helper_testbed (exit status: 1)

FAIL: test_testbed_api_2peers_1controller
=========================================

Nov 20 12:09:28-400548 util-disk-714 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:28-400601 test_testbed_api_2peers_1controller-714 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api.conf', exit ...
FAIL test_testbed_api_2peers_1controller (exit status: 1)

FAIL: test_testbed_api_controllerlink
=====================================

Nov 20 12:09:28-568902 util-disk-746 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:28-568958 test_testbed_api_controllerlink-746 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api.conf', exit ...
FAIL test_testbed_api_controllerlink (exit status: 1)

FAIL: test_testbed_api_3peers_3controllers
==========================================

Nov 20 12:09:28-737094 util-disk-778 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:28-737146 test_testbed_api_3peers_3controllers-778 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api.conf', exit ...
FAIL test_testbed_api_3peers_3controllers (exit status: 1)

FAIL: test_testbed_api_testbed_run
==================================

Nov 20 12:09:28-902547 util-disk-810 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:28-902601 test_testbed_api_testbed_run-810 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api.conf', exit ...
FAIL test_testbed_api_testbed_run (exit status: 1)

FAIL: test_testbed_api_test
===========================

Nov 20 12:09:29-069726 util-disk-842 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:29-069779 test_testbed_api_test-842 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api.conf', exit ...
FAIL test_testbed_api_test (exit status: 1)

FAIL: test_testbed_api_test_timeout
===================================

Nov 20 12:09:29-236359 util-disk-874 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:29-236418 test_testbed_api_test-874 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_test_timeout.conf', exit ...
FAIL test_testbed_api_test_timeout (exit status: 1)

FAIL: test_testbed_api_statistics
=================================

Nov 20 12:09:29-403676 util-disk-906 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:29-403732 test_testbed_api_statistics-906 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_statistics.conf', exit ...
FAIL test_testbed_api_statistics (exit status: 1)

FAIL: test_testbed_api_peer_reconfiguration
===========================================

Nov 20 12:09:29-570941 util-disk-938 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:29-570995 test_testbed_api_peer_reconfiguration-938 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api.conf', exit ...
FAIL test_testbed_api_peer_reconfiguration (exit status: 1)

FAIL: test_testbed_api_peers_manage_services
============================================

Nov 20 12:09:29-738391 util-disk-970 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:29-738448 test_testbed_api_peers_manage_services-970 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api.conf', exit ...
FAIL test_testbed_api_peers_manage_services (exit status: 1)

FAIL: test_testbed_api_topology
===============================

Nov 20 12:09:29-906052 util-disk-1002 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:29-906108 test_testbed_api_test-1002 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api.conf', exit ...
FAIL test_testbed_api_topology (exit status: 1)

FAIL: test_testbed_api_topology_clique
======================================

Nov 20 12:09:30-073296 util-disk-1034 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:30-073352 test_testbed_api_test-1034 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api.conf', exit ...
FAIL test_testbed_api_topology_clique (exit status: 1)

FAIL: test_testbed_api_testbed_run_topologyrandom
=================================================

Nov 20 12:09:30-239306 util-disk-1066 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:30-239361 test_testbed_api_testbed_run-1066 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_testbed_run_topologyrandom.conf', exit ...
FAIL test_testbed_api_testbed_run_topologyrandom (exit status: 1)

FAIL: test_testbed_api_testbed_run_topologyline
===============================================

Nov 20 12:09:30-405223 util-disk-1098 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:30-405278 test_testbed_api_testbed_run-1098 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_testbed_run_topologyline.conf', exit ...
FAIL test_testbed_api_testbed_run_topologyline (exit status: 1)

FAIL: test_testbed_api_testbed_run_topologystar
===============================================

Nov 20 12:09:30-571852 util-disk-1130 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:30-571908 test_testbed_api_testbed_run-1130 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_testbed_run_topologystar.conf', exit ...
FAIL test_testbed_api_testbed_run_topologystar (exit status: 1)

FAIL: test_testbed_api_testbed_run_topologyclique
=================================================

Nov 20 12:09:30-737658 util-disk-1162 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:30-737715 test_testbed_api_testbed_run-1162 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_testbed_run_topologyclique.conf', exit ...
FAIL test_testbed_api_testbed_run_topologyclique (exit status: 1)

FAIL: test_testbed_api_testbed_run_topologyring
===============================================

Nov 20 12:09:30-903140 util-disk-1194 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:30-903197 test_testbed_api_testbed_run-1194 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_testbed_run_topologyring.conf', exit ...
FAIL test_testbed_api_testbed_run_topologyring (exit status: 1)

FAIL: test_testbed_api_testbed_run_topology2dtorus
==================================================

Nov 20 12:09:31-068773 util-disk-1226 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:31-068827 test_testbed_api_testbed_run-1226 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_testbed_run_topology2dtorus.conf', exit ...
FAIL test_testbed_api_testbed_run_topology2dtorus (exit status: 1)

FAIL: test_testbed_api_testbed_run_topologysmallworld
=====================================================

Nov 20 12:09:31-234198 util-disk-1258 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:31-234252 test_testbed_api_testbed_run-1258 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_testbed_run_topologysmallworld.conf', exit ...
FAIL test_testbed_api_testbed_run_topologysmallworld (exit status: 1)

FAIL: test_testbed_api_testbed_run_topologysmallworldring
=========================================================

Nov 20 12:09:31-401150 util-disk-1290 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:31-401206 test_testbed_api_testbed_run-1290 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_testbed_run_topologysmallworldring.conf', exit ...
FAIL test_testbed_api_testbed_run_topologysmallworldring (exit status: 1)

FAIL: test_testbed_api_testbed_run_topologyfromfile
===================================================

Nov 20 12:09:31-566878 util-disk-1322 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:31-566935 test_testbed_api_testbed_run-1322 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_testbed_run_topologyfromfile.conf', exit ...
FAIL test_testbed_api_testbed_run_topologyfromfile (exit status: 1)

FAIL: test_testbed_api_testbed_run_topologyscalefree
====================================================

Nov 20 12:09:31-732795 util-disk-1354 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:31-732851 test_testbed_api_testbed_run-1354 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_testbed_run_topologyscalefree.conf', exit ...
FAIL test_testbed_api_testbed_run_topologyscalefree (exit status: 1)

FAIL: test_testbed_api_barriers
===============================

Nov 20 12:09:31-898917 util-disk-1386 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:31-898970 test_testbed_api_barriers-1386 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_api_barriers.conf', exit ...
FAIL test_testbed_api_barriers (exit status: 1)

FAIL: test_testbed_underlay
===========================

Nov 20 12:09:32-065282 util-disk-1418 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:32-065332 test_testbed_underlay-1418 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/testbed/test_testbed_underlay.conf', exit ...
FAIL test_testbed_underlay (exit status: 1)

=================================================
   gnunet 0.11.6: src/namestore/test-suite.log
=================================================

# TOTAL: 39
# PASS:  2
# SKIP:  0
# XFAIL: 0
# FAIL:  37
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_namestore_api_store_sqlite
=====================================

Nov 20 12:10:21-011886 testing-api-9679 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_store_sqlite (exit status: 1)

FAIL: test_namestore_api_store_update_sqlite
============================================

Nov 20 12:10:21-183359 testing-api-9711 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_store_update_sqlite (exit status: 1)

FAIL: test_namestore_api_zone_iteration_sqlite
==============================================

Nov 20 12:10:21-352416 testing-api-9743 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_zone_iteration_sqlite (exit status: 1)

FAIL: test_namestore_api_remove_sqlite
======================================

Nov 20 12:10:21-520897 testing-api-9775 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_remove_sqlite (exit status: 1)

FAIL: test_namestore_api_lookup_nick_sqlite
===========================================

Nov 20 12:10:21-692356 testing-api-9807 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_lookup_nick_sqlite (exit status: 1)

FAIL: test_namestore_api_monitoring_sqlite
==========================================

Nov 20 12:10:21-860773 testing-api-9839 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_monitoring_sqlite (exit status: 1)

FAIL: test_namestore_api_lookup_public_sqlite
=============================================

Nov 20 12:10:22-032198 testing-api-9871 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_lookup_public_sqlite (exit status: 1)

FAIL: test_namestore_api_lookup_private_sqlite
==============================================

Nov 20 12:10:22-203774 testing-api-9903 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_lookup_private_sqlite (exit status: 1)

FAIL: test_namestore_api_lookup_shadow_sqlite
=============================================

Nov 20 12:10:22-374448 testing-api-9935 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_lookup_shadow_sqlite (exit status: 1)

FAIL: test_namestore_api_lookup_shadow_filter_sqlite
====================================================

Nov 20 12:10:22-546395 testing-api-9967 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_lookup_shadow_filter_sqlite (exit status: 1)

FAIL: test_namestore_api_remove_not_existing_record_sqlite
==========================================================

Nov 20 12:10:22-714899 testing-api-9999 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_remove_not_existing_record_sqlite (exit status: 1)

FAIL: test_namestore_api_zone_iteration_nick_sqlite
===================================================

Nov 20 12:10:22-884278 testing-api-10031 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_zone_iteration_nick_sqlite (exit status: 1)

FAIL: test_namestore_api_zone_iteration_specific_zone_sqlite
============================================================

Nov 20 12:10:23-053070 testing-api-10063 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_zone_iteration_specific_zone_sqlite (exit status: 1)

FAIL: test_namestore_api_zone_iteration_stop_sqlite
===================================================

Nov 20 12:10:23-222112 testing-api-10095 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_zone_iteration_stop_sqlite (exit status: 1)

FAIL: test_namestore_api_monitoring_existing_sqlite
===================================================

Nov 20 12:10:23-391753 testing-api-10127 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:10:23-391843 test-namestore-api-monitoring-existing-10127 ERROR Assertion failed at test_namestore_api_monitoring_existing.c:396.
FAIL test_namestore_api_monitoring_existing_sqlite (exit status: 1)

FAIL: test_namestore_api_zone_to_name_sqlite
============================================

Nov 20 12:10:23-559169 testing-api-10159 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_zone_to_name_sqlite (exit status: 1)

FAIL: perf_namestore_api_zone_iteration_sqlite
==============================================

Nov 20 12:10:23-729156 testing-api-10191 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL perf_namestore_api_zone_iteration_sqlite (exit status: 1)

FAIL: test_namestore_api_store_flat
===================================

Nov 20 12:10:24-064234 testing-api-10255 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_store_flat (exit status: 1)

FAIL: test_namestore_api_store_update_flat
==========================================

Nov 20 12:10:24-236142 testing-api-10287 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_store_update_flat (exit status: 1)

FAIL: test_namestore_api_remove_flat
====================================

Nov 20 12:10:24-404345 testing-api-10319 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_remove_flat (exit status: 1)

FAIL: test_namestore_api_zone_iteration_flat
============================================

Nov 20 12:10:24-574686 testing-api-10351 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_zone_iteration_flat (exit status: 1)

FAIL: test_namestore_api_lookup_nick_flat
=========================================

Nov 20 12:10:24-744845 testing-api-10383 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_lookup_nick_flat (exit status: 1)

FAIL: test_namestore_api_monitoring_flat
========================================

Nov 20 12:10:24-913446 testing-api-10415 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_monitoring_flat (exit status: 1)

FAIL: test_namestore_api_lookup_public_flat
===========================================

Nov 20 12:10:25-083566 testing-api-10447 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_lookup_public_flat (exit status: 1)

FAIL: test_namestore_api_lookup_private_flat
============================================

Nov 20 12:10:25-253339 testing-api-10479 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_lookup_private_flat (exit status: 1)

FAIL: test_namestore_api_lookup_shadow_flat
===========================================

Nov 20 12:10:25-424718 testing-api-10511 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_lookup_shadow_flat (exit status: 1)

FAIL: test_namestore_api_lookup_shadow_filter_flat
==================================================

Nov 20 12:10:25-595557 testing-api-10543 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_lookup_shadow_filter_flat (exit status: 1)

FAIL: test_namestore_api_remove_not_existing_record_flat
========================================================

Nov 20 12:10:25-765414 testing-api-10575 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_remove_not_existing_record_flat (exit status: 1)

FAIL: test_namestore_api_zone_iteration_nick_flat
=================================================

Nov 20 12:10:25-934814 testing-api-10607 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_zone_iteration_nick_flat (exit status: 1)

FAIL: test_namestore_api_zone_iteration_specific_zone_flat
==========================================================

Nov 20 12:10:26-105063 testing-api-10639 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_zone_iteration_specific_zone_flat (exit status: 1)

FAIL: test_namestore_api_zone_iteration_stop_flat
=================================================

Nov 20 12:10:26-273851 testing-api-10671 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_zone_iteration_stop_flat (exit status: 1)

FAIL: test_namestore_api_monitoring_existing_flat
=================================================

Nov 20 12:10:26-442421 testing-api-10703 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:10:26-442510 test-namestore-api-monitoring-existing-10703 ERROR Assertion failed at test_namestore_api_monitoring_existing.c:396.
FAIL test_namestore_api_monitoring_existing_flat (exit status: 1)

FAIL: test_namestore_api_zone_to_name_flat
==========================================

Nov 20 12:10:26-609325 testing-api-10735 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namestore_api_zone_to_name_flat (exit status: 1)

FAIL: perf_namestore_api_zone_iteration_flat
============================================

Nov 20 12:10:26-777581 testing-api-10767 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL perf_namestore_api_zone_iteration_flat (exit status: 1)

FAIL: test_namestore_put.sh
===========================

../../build-aux/test-driver: ./test_namestore_put.sh: /bin/bash: bad interpreter: No such file or directory
FAIL test_namestore_put.sh (exit status: 126)

FAIL: test_namestore_lookup.sh
==============================

../../build-aux/test-driver: ./test_namestore_lookup.sh: /bin/bash: bad interpreter: No such file or directory
FAIL test_namestore_lookup.sh (exit status: 126)

FAIL: test_namestore_delete.sh
==============================

../../build-aux/test-driver: ./test_namestore_delete.sh: /bin/bash: bad interpreter: No such file or directory
FAIL test_namestore_delete.sh (exit status: 126)

=================================================
   gnunet 0.11.6: src/namecache/test-suite.log
=================================================

# TOTAL: 2
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_namecache_api_cache_block
====================================

Nov 20 12:09:58-020338 testing-api-5708 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_namecache_api_cache_block (exit status: 1)

==================================================
   gnunet 0.11.6: src/revocation/test-suite.log
==================================================

# TOTAL: 2
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_local_revocation.py
==============================

../../build-aux/test-driver: ./test_local_revocation.py: :: bad interpreter: No such file or directory
FAIL test_local_revocation.py (exit status: 126)

FAIL: test_revocation
=====================

Nov 20 12:10:49-977017 util-disk-16141 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:49-977069 test-revocation-16141 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/revocation/test_revocation.conf', exit ...
FAIL test_revocation (exit status: 1)

=================================================
   gnunet 0.11.6: src/consensus/test-suite.log
=================================================

# TOTAL: 1
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_consensus_api
========================

Nov 20 12:10:47-417754 testing-api-15724 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_consensus_api (exit status: 1)

================================================
   gnunet 0.11.6: src/peerinfo/test-suite.log
================================================

# TOTAL: 4
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  4
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_peerinfo_shipped_hellos
==================================

Nov 20 12:07:54-337015 testing-api-49389 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_peerinfo_shipped_hellos (exit status: 1)

FAIL: test_peerinfo_api
=======================

Nov 20 12:07:54-505119 testing-api-49421 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_peerinfo_api (exit status: 1)

FAIL: test_peerinfo_api_friend_only
===================================

Nov 20 12:07:54-673252 testing-api-49453 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_peerinfo_api_friend_only (exit status: 1)

FAIL: test_peerinfo_api_notify_friend_only
==========================================

Nov 20 12:07:54-841449 testing-api-49485 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_peerinfo_api_notify_friend_only (exit status: 1)

=====================================================
   gnunet 0.11.6: src/secretsharing/test-suite.log
=====================================================

# TOTAL: 1
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_secretsharing_api
============================

Nov 20 12:11:28-519009 testing-api-20961 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_secretsharing_api (exit status: 1)

==========================================
   gnunet 0.11.6: src/pt/test-suite.log
==========================================

# TOTAL: 5
# PASS:  0
# SKIP:  5
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

SKIP: test_gnunet_vpn-4_to_6
============================

WARNING: System unable to run test, skipping.
SKIP test_gnunet_vpn-4_to_6 (exit status: 77)

SKIP: test_gnunet_vpn-6_to_4
============================

WARNING: System unable to run test, skipping.
SKIP test_gnunet_vpn-6_to_4 (exit status: 77)

SKIP: test_gnunet_vpn-6_over
============================

WARNING: System unable to run test, skipping.
SKIP test_gnunet_vpn-6_over (exit status: 77)

SKIP: test_gnunet_vpn-4_over
============================

WARNING: System unable to run test, skipping.
SKIP test_gnunet_vpn-4_over (exit status: 77)

SKIP: test_gns_vpn
==================

Nov 20 12:11:27-606879 test-gns-vpn-20769 ERROR `access' failed on file `/dev/net/tun' at test_gns_vpn.c:805 with error: No such file or directory
WARNING: System unable to run test, skipping.
SKIP test_gns_vpn (exit status: 77)

=================================================
   gnunet 0.11.6: src/transport/test-suite.log
=================================================

# TOTAL: 55
# PASS:  2
# SKIP:  0
# XFAIL: 0
# FAIL:  53
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_transport_address_switch_tcp
=======================================

Nov 20 12:08:49-127983 testing-api-60085 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:49-128070 test_transport_address_switch_tcp-60085 ERROR Failed to initialize testing library!
FAIL test_transport_address_switch_tcp (exit status: 1)

FAIL: test_transport_address_switch_udp
=======================================

Nov 20 12:08:49-298526 testing-api-60117 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:49-298607 test_transport_address_switch_udp-60117 ERROR Failed to initialize testing library!
FAIL test_transport_address_switch_udp (exit status: 1)

FAIL: test_transport_address_switch_http
========================================

Nov 20 12:08:49-469742 testing-api-60149 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:49-469826 test_transport_address_switch_http-60149 ERROR Failed to initialize testing library!
FAIL test_transport_address_switch_http (exit status: 1)

FAIL: test_transport_address_switch_https
=========================================

Nov 20 12:08:49-641996 testing-api-60181 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:49-642078 test_transport_address_switch_https-60181 ERROR Failed to initialize testing library!
FAIL test_transport_address_switch_https (exit status: 1)

FAIL: test_plugin_tcp
=====================

Nov 20 12:08:50-148956 util-disk-60277 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:50-149004 test-plugin-transport-60277 ERROR Assertion failed at configuration.c:166.
Nov 20 12:08:50-149011 test-plugin-transport-60277 ERROR Assertion failed at disk.c:2737.
Nov 20 12:08:50-149058 util-disk-60277 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:50-149067 test-plugin-transport-60277 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/transport/test_plugin_transport_data.conf', exit ...
Nov 20 12:08:50-149083 util-disk-60277 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:50-149090 test-plugin-transport-60277 ERROR Assertion failed at configuration.c:166.
Nov 20 12:08:50-149096 test-plugin-transport-60277 ERROR Assertion failed at disk.c:2737.
FAIL test_plugin_tcp (exit status: 1)

FAIL: test_plugin_udp
=====================

Nov 20 12:08:50-320770 util-disk-60309 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:50-320818 test-plugin-transport-60309 ERROR Assertion failed at configuration.c:166.
Nov 20 12:08:50-320825 test-plugin-transport-60309 ERROR Assertion failed at disk.c:2737.
Nov 20 12:08:50-320872 util-disk-60309 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:50-320881 test-plugin-transport-60309 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/transport/test_plugin_transport_data.conf', exit ...
Nov 20 12:08:50-320896 util-disk-60309 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:50-320903 test-plugin-transport-60309 ERROR Assertion failed at configuration.c:166.
Nov 20 12:08:50-320909 test-plugin-transport-60309 ERROR Assertion failed at disk.c:2737.
FAIL test_plugin_udp (exit status: 1)

FAIL: test_plugin_unix
======================

Nov 20 12:08:50-492664 util-disk-60341 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:50-492713 test-plugin-transport-60341 ERROR Assertion failed at configuration.c:166.
Nov 20 12:08:50-492721 test-plugin-transport-60341 ERROR Assertion failed at disk.c:2737.
Nov 20 12:08:50-492767 util-disk-60341 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:50-492776 test-plugin-transport-60341 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/transport/test_plugin_transport_data.conf', exit ...
Nov 20 12:08:50-492792 util-disk-60341 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:50-492799 test-plugin-transport-60341 ERROR Assertion failed at configuration.c:166.
Nov 20 12:08:50-492805 test-plugin-transport-60341 ERROR Assertion failed at disk.c:2737.
FAIL test_plugin_unix (exit status: 1)

FAIL: test_transport_api_blacklisting_tcp
=========================================

Nov 20 12:08:50-663223 testing-api-60373 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:50-663306 test_transport_api_blacklisting_tcp-60373 ERROR Failed to initialize testing library!
FAIL test_transport_api_blacklisting_tcp (exit status: 1)

FAIL: test_transport_api_disconnect_tcp
=======================================

Nov 20 12:08:50-833317 testing-api-60405 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:50-833402 test_transport_api_disconnect_tcp-60405 ERROR Failed to initialize testing library!
FAIL test_transport_api_disconnect_tcp (exit status: 1)

FAIL: test_transport_api_tcp
============================

Nov 20 12:08:51-000954 testing-api-60437 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:51-001035 test_transport_api_tcp-60437 ERROR Failed to initialize testing library!
FAIL test_transport_api_tcp (exit status: 1)

FAIL: test_transport_api_restart_1peer
======================================

Nov 20 12:08:51-172916 testing-api-60469 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:51-173002 test_transport_api_restart_1peer-60469 ERROR Failed to initialize testing library!
FAIL test_transport_api_restart_1peer (exit status: 1)

FAIL: test_transport_api_restart_2peers
=======================================

Nov 20 12:08:51-344809 testing-api-60501 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:51-344894 test_transport_api_restart_2peers-60501 ERROR Failed to initialize testing library!
FAIL test_transport_api_restart_2peers (exit status: 1)

FAIL: test_transport_api_limited_sockets_tcp
============================================

Nov 20 12:08:51-512498 testing-api-60533 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:51-512584 test_transport_api_limited_sockets_tcp-60533 ERROR Failed to initialize testing library!
FAIL test_transport_api_limited_sockets_tcp (exit status: 1)

FAIL: test_transport_api_tcp_nat
================================

Nov 20 12:08:51-681434 testing-api-60565 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:51-681518 test_transport_api_tcp_nat-60565 ERROR Failed to initialize testing library!
FAIL test_transport_api_tcp_nat (exit status: 1)

FAIL: test_transport_api_udp
============================

Nov 20 12:08:51-849101 testing-api-60597 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:51-849187 test_transport_api_udp-60597 ERROR Failed to initialize testing library!
FAIL test_transport_api_udp (exit status: 1)

FAIL: test_transport_api_unix
=============================

Nov 20 12:08:52-016542 testing-api-60629 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:52-016629 test_transport_api_unix-60629 ERROR Failed to initialize testing library!
FAIL test_transport_api_unix (exit status: 1)

FAIL: test_transport_api_unix_abstract
======================================

Nov 20 12:08:52-183963 testing-api-60661 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:52-184048 test_transport_api_unix_abstract-60661 ERROR Failed to initialize testing library!
FAIL test_transport_api_unix_abstract (exit status: 1)

FAIL: test_transport_api_udp_nat
================================

Nov 20 12:08:52-352502 testing-api-60693 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:52-352589 test_transport_api_udp_nat-60693 ERROR Failed to initialize testing library!
FAIL test_transport_api_udp_nat (exit status: 1)

FAIL: test_transport_api_http
=============================

Nov 20 12:08:52-520214 testing-api-60725 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:52-520297 test_transport_api_http-60725 ERROR Failed to initialize testing library!
FAIL test_transport_api_http (exit status: 1)

FAIL: test_transport_api_https
==============================

Nov 20 12:08:52-687280 testing-api-60757 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:52-687363 test_transport_api_https-60757 ERROR Failed to initialize testing library!
FAIL test_transport_api_https (exit status: 1)

FAIL: test_transport_api_multi
==============================

Nov 20 12:08:52-855609 testing-api-60789 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:52-855693 test_transport_api_multi-60789 ERROR Failed to initialize testing library!
FAIL test_transport_api_multi (exit status: 1)

FAIL: test_transport_api_monitor_peers
======================================

Nov 20 12:08:53-024147 testing-api-60821 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:53-024230 test_transport_api_monitor_peers-60821 ERROR Failed to initialize testing library!
FAIL test_transport_api_monitor_peers (exit status: 1)

FAIL: test_transport_blacklisting_no_bl
=======================================

Nov 20 12:08:53-193882 testing-api-60853 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:53-193962 test-transport-api-blacklisting-60853 ERROR Failed to initialize testing library!
Nov 20 12:08:53-194018 util-disk-60853 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:53-194028 test-transport-api-blacklisting-60853 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/transport/test_transport_api_data.conf', exit ...
FAIL test_transport_blacklisting_no_bl (exit status: 1)

FAIL: test_transport_blacklisting_outbound_bl_full
==================================================

Nov 20 12:08:53-364232 testing-api-60885 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:53-364325 test-transport-api-blacklisting-60885 ERROR Failed to initialize testing library!
Nov 20 12:08:53-364380 util-disk-60885 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:53-364389 test-transport-api-blacklisting-60885 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/transport/test_transport_api_data.conf', exit ...
FAIL test_transport_blacklisting_outbound_bl_full (exit status: 1)

FAIL: test_transport_blacklisting_outbound_bl_plugin
====================================================

Nov 20 12:08:53-535668 testing-api-60917 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:53-535748 test-transport-api-blacklisting-60917 ERROR Failed to initialize testing library!
Nov 20 12:08:53-535802 util-disk-60917 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:53-535811 test-transport-api-blacklisting-60917 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/transport/test_transport_api_data.conf', exit ...
FAIL test_transport_blacklisting_outbound_bl_plugin (exit status: 1)

FAIL: test_transport_blacklisting_inbound_bl_plugin
===================================================

Nov 20 12:08:53-706032 testing-api-60949 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:53-706114 test-transport-api-blacklisting-60949 ERROR Failed to initialize testing library!
Nov 20 12:08:53-706169 util-disk-60949 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:53-706178 test-transport-api-blacklisting-60949 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/transport/test_transport_api_data.conf', exit ...
FAIL test_transport_blacklisting_inbound_bl_plugin (exit status: 1)

FAIL: test_transport_blacklisting_inbound_bl_full
=================================================

Nov 20 12:08:53-877226 testing-api-60981 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:53-877310 test-transport-api-blacklisting-60981 ERROR Failed to initialize testing library!
Nov 20 12:08:53-877366 util-disk-60981 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:53-877375 test-transport-api-blacklisting-60981 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/transport/test_transport_api_data.conf', exit ...
FAIL test_transport_blacklisting_inbound_bl_full (exit status: 1)

FAIL: test_transport_blacklisting_multiple_plugins
==================================================

Nov 20 12:08:54-049517 testing-api-61013 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:54-049605 test-transport-api-blacklisting-61013 ERROR Failed to initialize testing library!
Nov 20 12:08:54-049660 util-disk-61013 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:54-049669 test-transport-api-blacklisting-61013 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/transport/test_transport_api_data.conf', exit ...
FAIL test_transport_blacklisting_multiple_plugins (exit status: 1)

FAIL: test_transport_api_manipulation_send_tcp
==============================================

Nov 20 12:08:54-218250 testing-api-61045 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:54-218336 test_transport_api_manipulation_send_tcp-61045 ERROR Failed to initialize testing library!
FAIL test_transport_api_manipulation_send_tcp (exit status: 1)

FAIL: test_transport_api_manipulation_recv_tcp
==============================================

Nov 20 12:08:54-387012 testing-api-61077 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:54-387095 test_transport_api_manipulation_recv_tcp-61077 ERROR Failed to initialize testing library!
FAIL test_transport_api_manipulation_recv_tcp (exit status: 1)

FAIL: test_transport_api_manipulation_cfg
=========================================

Nov 20 12:08:54-555344 testing-api-61109 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:54-555426 test_transport_api_manipulation_cfg-61109 ERROR Failed to initialize testing library!
FAIL test_transport_api_manipulation_cfg (exit status: 1)

FAIL: test_transport_api_reliability_tcp
========================================

Nov 20 12:08:54-723853 testing-api-61141 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:54-723936 test_transport_api_reliability_tcp-61141 ERROR Failed to initialize testing library!
FAIL test_transport_api_reliability_tcp (exit status: 1)

FAIL: test_transport_api_reliability_tcp_nat
============================================

Nov 20 12:08:54-892042 testing-api-61173 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:54-892125 test_transport_api_reliability_tcp_nat-61173 ERROR Failed to initialize testing library!
FAIL test_transport_api_reliability_tcp_nat (exit status: 1)

FAIL: test_transport_api_reliability_udp
========================================

Nov 20 12:08:55-060038 testing-api-61205 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:55-060121 test_transport_api_reliability_udp-61205 ERROR Failed to initialize testing library!
FAIL test_transport_api_reliability_udp (exit status: 1)

FAIL: test_transport_api_reliability_unix
=========================================

Nov 20 12:08:55-228142 testing-api-61237 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:55-228224 test_transport_api_reliability_unix-61237 ERROR Failed to initialize testing library!
FAIL test_transport_api_reliability_unix (exit status: 1)

FAIL: test_transport_api_reliability_http
=========================================

Nov 20 12:08:55-396270 testing-api-61269 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:55-396364 test_transport_api_reliability_http-61269 ERROR Failed to initialize testing library!
FAIL test_transport_api_reliability_http (exit status: 1)

FAIL: test_transport_api_reliability_http_xhr
=============================================

Nov 20 12:08:55-564267 testing-api-61301 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:55-564362 test_transport_api_reliability_http_xhr-61301 ERROR Failed to initialize testing library!
FAIL test_transport_api_reliability_http_xhr (exit status: 1)

FAIL: test_transport_api_reliability_https
==========================================

Nov 20 12:08:55-732707 testing-api-61333 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:55-732788 test_transport_api_reliability_https-61333 ERROR Failed to initialize testing library!
FAIL test_transport_api_reliability_https (exit status: 1)

FAIL: test_transport_api_reliability_https_xhr
==============================================

Nov 20 12:08:55-901207 testing-api-61365 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:55-901293 test_transport_api_reliability_https_xhr-61365 ERROR Failed to initialize testing library!
FAIL test_transport_api_reliability_https_xhr (exit status: 1)

FAIL: test_quota_compliance_tcp
===============================

Nov 20 12:08:56-072671 testing-api-61397 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:56-072761 test_quota_compliance_tcp-61397 ERROR Failed to initialize testing library!
Nov 20 12:08:56-072770 test_quota_compliance_tcp-61397 ERROR Assertion failed at test_quota_compliance.c:305.
FAIL test_quota_compliance_tcp (exit status: 1)

FAIL: test_quota_compliance_tcp_asymmetric
==========================================

Nov 20 12:08:56-244057 testing-api-61429 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:56-244144 test_quota_compliance_tcp_asymmetric-61429 ERROR Failed to initialize testing library!
Nov 20 12:08:56-244153 test_quota_compliance_tcp_asymmetric-61429 ERROR Assertion failed at test_quota_compliance.c:305.
FAIL test_quota_compliance_tcp_asymmetric (exit status: 1)

FAIL: test_quota_compliance_udp
===============================

Nov 20 12:08:56-415128 testing-api-61461 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:56-415215 test_quota_compliance_udp-61461 ERROR Failed to initialize testing library!
Nov 20 12:08:56-415224 test_quota_compliance_udp-61461 ERROR Assertion failed at test_quota_compliance.c:305.
FAIL test_quota_compliance_udp (exit status: 1)

FAIL: test_quota_compliance_unix
================================

Nov 20 12:08:56-587290 testing-api-61493 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:56-587377 test_quota_compliance_unix-61493 ERROR Failed to initialize testing library!
Nov 20 12:08:56-587387 test_quota_compliance_unix-61493 ERROR Assertion failed at test_quota_compliance.c:305.
FAIL test_quota_compliance_unix (exit status: 1)

FAIL: test_quota_compliance_unix_asymmetric
===========================================

Nov 20 12:08:56-758431 testing-api-61525 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:56-758521 test_quota_compliance_unix_asymmetric-61525 ERROR Failed to initialize testing library!
Nov 20 12:08:56-758530 test_quota_compliance_unix_asymmetric-61525 ERROR Assertion failed at test_quota_compliance.c:305.
FAIL test_quota_compliance_unix_asymmetric (exit status: 1)

FAIL: test_quota_compliance_http
================================

Nov 20 12:08:56-930497 testing-api-61557 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:56-930586 test_quota_compliance_http-61557 ERROR Failed to initialize testing library!
Nov 20 12:08:56-930595 test_quota_compliance_http-61557 ERROR Assertion failed at test_quota_compliance.c:305.
FAIL test_quota_compliance_http (exit status: 1)

FAIL: test_quota_compliance_http_asymmetric
===========================================

Nov 20 12:08:57-101728 testing-api-61589 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:57-101818 test_quota_compliance_http_asymmetric-61589 ERROR Failed to initialize testing library!
Nov 20 12:08:57-101828 test_quota_compliance_http_asymmetric-61589 ERROR Assertion failed at test_quota_compliance.c:305.
FAIL test_quota_compliance_http_asymmetric (exit status: 1)

FAIL: test_quota_compliance_https
=================================

Nov 20 12:08:57-273962 testing-api-61621 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:57-274052 test_quota_compliance_https-61621 ERROR Failed to initialize testing library!
Nov 20 12:08:57-274062 test_quota_compliance_https-61621 ERROR Assertion failed at test_quota_compliance.c:305.
FAIL test_quota_compliance_https (exit status: 1)

FAIL: test_quota_compliance_https_asymmetric
============================================

Nov 20 12:08:57-445386 testing-api-61653 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:57-445473 test_quota_compliance_https_asymmetric-61653 ERROR Failed to initialize testing library!
Nov 20 12:08:57-445482 test_quota_compliance_https_asymmetric-61653 ERROR Assertion failed at test_quota_compliance.c:305.
FAIL test_quota_compliance_https_asymmetric (exit status: 1)

FAIL: test_transport_api_timeout_tcp
====================================

Nov 20 12:08:57-613622 testing-api-61685 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:57-613705 test_transport_api_timeout_tcp-61685 ERROR Failed to initialize testing library!
FAIL test_transport_api_timeout_tcp (exit status: 1)

FAIL: test_transport_api_timeout_udp
====================================

Nov 20 12:08:57-781340 testing-api-61717 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:57-781426 test_transport_api_timeout_udp-61717 ERROR Failed to initialize testing library!
FAIL test_transport_api_timeout_udp (exit status: 1)

FAIL: test_transport_api_timeout_unix
=====================================

Nov 20 12:08:57-949383 testing-api-61749 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:57-949466 test_transport_api_timeout_unix-61749 ERROR Failed to initialize testing library!
FAIL test_transport_api_timeout_unix (exit status: 1)

FAIL: test_transport_api_timeout_http
=====================================

Nov 20 12:08:58-117105 testing-api-61781 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:58-117189 test_transport_api_timeout_http-61781 ERROR Failed to initialize testing library!
FAIL test_transport_api_timeout_http (exit status: 1)

FAIL: test_transport_api_timeout_https
======================================

Nov 20 12:08:58-284881 testing-api-61813 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:58-284965 test_transport_api_timeout_https-61813 ERROR Failed to initialize testing library!
FAIL test_transport_api_timeout_https (exit status: 1)

================================================
   gnunet 0.11.6: src/identity/test-suite.log
================================================

# TOTAL: 2
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_identity
===================

Nov 20 12:09:55-959201 testing-api-5353 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_identity (exit status: 1)

FAIL: test_identity_defaults
============================

Nov 20 12:09:56-125193 testing-api-5385 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_identity_defaults (exit status: 1)

===============================================
   gnunet 0.11.6: src/testing/test-suite.log
===============================================

# TOTAL: 4
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  4
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_testing_portreservation
==================================

Nov 20 12:07:47-967725 util-disk-48417 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:47-967775 test_testing_new_portreservation-48417 ERROR Unreadable or malformed configuration, exit ...
FAIL test_testing_portreservation (exit status: 1)

FAIL: test_testing_peerstartup
==============================

Nov 20 12:07:48-131046 util-disk-48449 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:48-131095 test_testing_peerstartup-48449 ERROR Unreadable or malformed configuration, exit ...
FAIL test_testing_peerstartup (exit status: 1)

FAIL: test_testing_peerstartup2
===============================

Nov 20 12:07:48-293896 util-disk-48481 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:48-293946 test_testing_new_peerstartup-48481 ERROR Unreadable or malformed configuration, exit ...
FAIL test_testing_peerstartup2 (exit status: 1)

FAIL: test_testing_servicestartup
=================================

Nov 20 12:07:48-458345 testing-api-48513 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:07:48-458429 test-testing-servicestartup-48513 ERROR Assertion failed at test_testing_servicestartup.c:69. Aborting.
FAIL test_testing_servicestartup (exit status: 134)

===========================================
   gnunet 0.11.6: src/dns/test-suite.log
===========================================

# TOTAL: 1
# PASS:  0
# SKIP:  1
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

SKIP: test_gnunet_dns.sh
========================

This test only works if run as root.  Skipping.
SKIP test_gnunet_dns.sh (exit status: 77)

==================================================
   gnunet 0.11.6: src/statistics/test-suite.log
==================================================

# TOTAL: 4
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  4
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_statistics_api
=========================

Nov 20 12:07:38-810328 util-os-installation-47367 WARNING `access' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/gnunet/libexec/gnunet-service-statistics' at os_installation.c:938 with error: No such file or directory
Nov 20 12:07:38-810383 test_statistics_api-47367 ERROR Assertion failed at test_statistics_api.c:207. Aborting.
FAIL test_statistics_api (exit status: 134)

FAIL: test_statistics_api_loop
==============================

FAIL test_statistics_api_loop (exit status: 134)

FAIL: test_statistics_api_watch
===============================

FAIL test_statistics_api_watch (exit status: 134)

FAIL: test_statistics_api_watch_zero_value
==========================================

FAIL test_statistics_api_watch_zero_value (exit status: 134)

===========================================
   gnunet 0.11.6: src/ats/test-suite.log
===========================================

# TOTAL: 3
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  3
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_ats_api_proportional
===============================

Nov 20 12:08:14-758408 testing-api-52727 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_ats_api_proportional (exit status: 1)

FAIL: test_ats_reservation_api_proportional
===========================================

Nov 20 12:08:14-927674 testing-api-52759 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_ats_reservation_api_proportional (exit status: 1)

FAIL: test_ats2_lib
===================

Nov 20 12:08:15-095758 testing-api-52791 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:08:15-095848 test-ats2-lib-52791 ERROR Running the testing peer failed.
FAIL test_ats2_lib (exit status: 1)

=============================================
   gnunet 0.11.6: src/hello/test-suite.log
=============================================

# TOTAL: 2
# PASS:  2
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

===========================================
   gnunet 0.11.6: src/nat/test-suite.log
===========================================

# TOTAL: 0
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

=================================================
   gnunet 0.11.6: src/ats-tests/test-suite.log
=================================================

# TOTAL: 6
# PASS:  6
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

=================================================
   gnunet 0.11.6: src/peerstore/test-suite.log
=================================================

# TOTAL: 6
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  5
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_peerstore_api_store
==============================

Nov 20 12:08:10-854481 testing-api-52123 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_peerstore_api_store (exit status: 1)

FAIL: test_peerstore_api_iterate
================================

Nov 20 12:08:11-020498 testing-api-52155 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_peerstore_api_iterate (exit status: 1)

FAIL: test_peerstore_api_watch
==============================

Nov 20 12:08:11-185501 testing-api-52187 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_peerstore_api_watch (exit status: 1)

FAIL: test_peerstore_api_sync
=============================

Nov 20 12:08:11-351911 testing-api-52219 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_peerstore_api_sync (exit status: 1)

FAIL: perf_peerstore_store
==========================

Nov 20 12:08:11-517918 testing-api-52251 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL perf_peerstore_store (exit status: 1)

=====================================================
   gnunet 0.11.6: src/fragmentation/test-suite.log
=====================================================

# TOTAL: 2
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_fragmentation
========================

Nov 20 12:08:16-817245 util-disk-53120 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:16-817301 test-fragmentation-53120 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/fragmentation/test_fragmentation_data.conf', exit ...

Had 0 good fragments, 0 duplicate fragments, 0 acks and 0 simulated drops of acks
FAIL test_fragmentation (exit status: 1)

FAIL: test_fragmentation_parallel
=================================

Nov 20 12:08:16-981712 util-disk-53152 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:08:16-981765 test-fragmentation-53152 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/fragmentation/test_fragmentation_data.conf', exit ...

Had 0 good fragments, 0 duplicate fragments, 0 acks and 0 simulated drops of acks
FAIL test_fragmentation_parallel (exit status: 1)

=============================================
   gnunet 0.11.6: src/cadet/test-suite.log
=============================================

# TOTAL: 20
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  20
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_cadet_local_mq
=========================

Nov 20 12:10:39-049660 testing-api-14371 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_cadet_local_mq (exit status: 2)

FAIL: test_cadet_2_forward
==========================

Nov 20 12:10:39-247565 util-disk-14403 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:39-247623 test_cadet_small-14403 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:39-247632 test_cadet_small-14403 ERROR FAILED! (0/4)
FAIL test_cadet_2_forward (exit status: 1)

FAIL: test_cadet_2_forward
==========================

Nov 20 12:10:39-247565 util-disk-14403 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:39-247623 test_cadet_small-14403 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:39-247632 test_cadet_small-14403 ERROR FAILED! (0/4)
FAIL test_cadet_2_forward (exit status: 1)

FAIL: test_cadet_2_signal
=========================

Nov 20 12:10:39-445568 util-disk-14435 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:39-445626 test_cadet_small-14435 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:39-445635 test_cadet_small-14435 ERROR FAILED! (0/4)
FAIL test_cadet_2_signal (exit status: 1)

FAIL: test_cadet_2_keepalive
============================

Nov 20 12:10:39-643307 util-disk-14467 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:39-643365 test_cadet_small-14467 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:39-643373 test_cadet_small-14467 ERROR FAILED! (0/1)
FAIL test_cadet_2_keepalive (exit status: 1)

FAIL: test_cadet_2_speed
========================

Nov 20 12:10:39-841150 util-disk-14499 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:39-841208 test_cadet_small-14499 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:39-841216 test_cadet_small-14499 ERROR FAILED! (0/504)
FAIL test_cadet_2_speed (exit status: 1)

FAIL: test_cadet_2_speed_ack
============================

Nov 20 12:10:40-038435 util-disk-14531 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:40-038490 test_cadet_small-14531 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:40-038499 test_cadet_small-14531 ERROR FAILED! (0/1002)
FAIL test_cadet_2_speed_ack (exit status: 1)

FAIL: test_cadet_2_speed_backwards
==================================

Nov 20 12:10:40-236530 util-disk-14563 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:40-236589 test_cadet_small-14563 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:40-236597 test_cadet_small-14563 ERROR FAILED! (0/504)
FAIL test_cadet_2_speed_backwards (exit status: 1)

FAIL: test_cadet_2_speed_reliable
=================================

Nov 20 12:10:40-434528 util-disk-14595 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:40-434584 test_cadet_small-14595 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet_drop.conf', exit ...
Nov 20 12:10:40-434593 test_cadet_small-14595 ERROR FAILED! (0/504)
FAIL test_cadet_2_speed_reliable (exit status: 1)

FAIL: test_cadet_2_speed_reliable_backwards
===========================================

Nov 20 12:10:40-632831 util-disk-14627 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:40-632892 test_cadet_small-14627 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet_drop.conf', exit ...
Nov 20 12:10:40-632901 test_cadet_small-14627 ERROR FAILED! (0/504)
FAIL test_cadet_2_speed_reliable_backwards (exit status: 1)

FAIL: test_cadet_2_reopen
=========================

Nov 20 12:10:40-830460 util-disk-14659 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:40-830518 test_cadet_small-14659 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:40-830526 test_cadet_small-14659 ERROR FAILED! (0/6)
FAIL test_cadet_2_reopen (exit status: 1)

FAIL: test_cadet_5_forward
==========================

Nov 20 12:10:41-028171 util-disk-14691 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:41-028229 test_cadet_small-14691 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:41-028238 test_cadet_small-14691 ERROR FAILED! (0/4)
FAIL test_cadet_5_forward (exit status: 1)

FAIL: test_cadet_5_signal
=========================

Nov 20 12:10:41-225241 util-disk-14723 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:41-225298 test_cadet_small-14723 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:41-225307 test_cadet_small-14723 ERROR FAILED! (0/4)
FAIL test_cadet_5_signal (exit status: 1)

FAIL: test_cadet_5_keepalive
============================

Nov 20 12:10:41-422347 util-disk-14755 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:41-422405 test_cadet_small-14755 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:41-422413 test_cadet_small-14755 ERROR FAILED! (0/1)
FAIL test_cadet_5_keepalive (exit status: 1)

FAIL: test_cadet_5_speed
========================

Nov 20 12:10:41-620161 util-disk-14787 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:41-620215 test_cadet_small-14787 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:41-620224 test_cadet_small-14787 ERROR FAILED! (0/504)
FAIL test_cadet_5_speed (exit status: 1)

FAIL: test_cadet_5_speed_ack
============================

Nov 20 12:10:41-817676 util-disk-14819 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:41-817732 test_cadet_small-14819 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:41-817740 test_cadet_small-14819 ERROR FAILED! (0/1002)
FAIL test_cadet_5_speed_ack (exit status: 1)

FAIL: test_cadet_5_speed_reliable
=================================

Nov 20 12:10:42-014331 util-disk-14851 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:42-014390 test_cadet_small-14851 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet_drop.conf', exit ...
Nov 20 12:10:42-014399 test_cadet_small-14851 ERROR FAILED! (0/504)
FAIL test_cadet_5_speed_reliable (exit status: 1)

FAIL: test_cadet_5_speed_reliable_backwards
===========================================

Nov 20 12:10:42-211065 util-disk-14883 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:42-211123 test_cadet_small-14883 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet_drop.conf', exit ...
Nov 20 12:10:42-211132 test_cadet_small-14883 ERROR FAILED! (0/504)
FAIL test_cadet_5_speed_reliable_backwards (exit status: 1)

FAIL: test_cadet_5_speed_backwards
==================================

Nov 20 12:10:42-408893 util-disk-14915 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:42-408951 test_cadet_small-14915 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:42-408959 test_cadet_small-14915 ERROR FAILED! (0/504)
FAIL test_cadet_5_speed_backwards (exit status: 1)

FAIL: test_cadet_5_reopen
=========================

Nov 20 12:10:42-605470 util-disk-14947 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:10:42-605531 test_cadet_small-14947 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/cadet/test_cadet.conf', exit ...
Nov 20 12:10:42-605539 test_cadet_small-14947 ERROR FAILED! (0/6)
FAIL test_cadet_5_reopen (exit status: 1)

======================================================
   gnunet 0.11.6: src/testbed-logger/test-suite.log
======================================================

# TOTAL: 1
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_testbed_logger_api
=============================

Nov 20 12:09:07-976199 test-testbed-logger-api-63123 ERROR Assertion failed at test_testbed_logger_api.c:262.
Nov 20 12:09:07-976295 testing-api-63123 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
Nov 20 12:09:07-976355 test-testbed-logger-63123 ERROR Assertion failed at test_testbed_logger_api.c:269.
FAIL test_testbed_logger_api (exit status: 1)

===============================================
   gnunet 0.11.6: src/reclaim/test-suite.log
===============================================

# TOTAL: 3
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  3
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_reclaim_attribute.sh
===============================

../../build-aux/test-driver: ./test_reclaim_attribute.sh: /bin/bash: bad interpreter: No such file or directory
FAIL test_reclaim_attribute.sh (exit status: 126)

FAIL: test_reclaim_issue.sh
===========================

../../build-aux/test-driver: ./test_reclaim_issue.sh: /bin/bash: bad interpreter: No such file or directory
FAIL test_reclaim_issue.sh (exit status: 126)

FAIL: test_reclaim_consume.sh
=============================

../../build-aux/test-driver: ./test_reclaim_consume.sh: /bin/bash: bad interpreter: No such file or directory
FAIL test_reclaim_consume.sh (exit status: 126)

=================================================
   gnunet 0.11.6: src/datacache/test-suite.log
=================================================

# TOTAL: 4
# PASS:  4
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

==========================================
   gnunet 0.11.6: src/fs/test-suite.log
==========================================

# TOTAL: 25
# PASS:  10
# SKIP:  0
# XFAIL: 0
# FAIL:  15
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_fs_download
======================

Nov 20 12:11:11-411570 testing-api-18788 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_download (exit status: 1)

FAIL: test_fs_download_indexed
==============================

Nov 20 12:11:11-581393 testing-api-18820 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_download_indexed (exit status: 1)

FAIL: test_fs_download_persistence
==================================

Nov 20 12:11:11-751074 testing-api-18852 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_download_persistence (exit status: 1)

FAIL: test_fs_list_indexed
==========================

Nov 20 12:11:12-087606 testing-api-18916 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_list_indexed (exit status: 1)

FAIL: test_fs_namespace
=======================

Nov 20 12:11:12-257901 testing-api-18948 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_namespace (exit status: 1)

FAIL: test_fs_namespace_list_updateable
=======================================

Nov 20 12:11:12-427916 testing-api-18980 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_namespace_list_updateable (exit status: 1)

FAIL: test_fs_publish
=====================

Nov 20 12:11:12-597410 testing-api-19012 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_publish (exit status: 1)

FAIL: test_fs_publish_persistence
=================================

Nov 20 12:11:12-767395 testing-api-19044 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_publish_persistence (exit status: 1)

FAIL: test_fs_search
====================

Nov 20 12:11:12-936782 testing-api-19076 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_search (exit status: 1)

FAIL: test_fs_search_with_and
=============================

Nov 20 12:11:13-105436 testing-api-19108 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_search_with_and (exit status: 1)

FAIL: test_fs_search_probes
===========================

Nov 20 12:11:13-275512 testing-api-19140 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_search_probes (exit status: 1)

FAIL: test_fs_search_persistence
================================

Nov 20 12:11:13-444237 testing-api-19172 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_search_persistence (exit status: 1)

FAIL: test_fs_start_stop
========================

Nov 20 12:11:13-613544 testing-api-19204 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_start_stop (exit status: 1)

FAIL: test_fs_unindex
=====================

Nov 20 12:11:13-782855 testing-api-19236 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_unindex (exit status: 1)

FAIL: test_fs_unindex_persistence
=================================

Nov 20 12:11:13-951524 testing-api-19268 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_fs_unindex_persistence (exit status: 1)

=====================================================
   gnunet 0.11.6: src/peerinfo-tool/test-suite.log
=====================================================

# TOTAL: 0
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

=====================================================
   gnunet 0.11.6: src/scalarproduct/test-suite.log
=====================================================

# TOTAL: 4
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  3
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_scalarproduct.sh
===========================

../../build-aux/test-driver: ./test_scalarproduct.sh: /bin/bash: bad interpreter: No such file or directory
FAIL test_scalarproduct.sh (exit status: 126)

FAIL: test_scalarproduct_negative.sh
====================================

../../build-aux/test-driver: ./test_scalarproduct_negative.sh: /bin/bash: bad interpreter: No such file or directory
FAIL test_scalarproduct_negative.sh (exit status: 126)

FAIL: test_scalarproduct_negativezero.sh
========================================

../../build-aux/test-driver: ./test_scalarproduct_negativezero.sh: /bin/bash: bad interpreter: No such file or directory
FAIL test_scalarproduct_negativezero.sh (exit status: 126)

=================================================
   gnunet 0.11.6: src/gnsrecord/test-suite.log
=================================================

# TOTAL: 4
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  4
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_gnsrecord_crypto
===========================

Nov 20 12:07:32-949124 util-disk-46523 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:32-949175 test-gnsrecord-crypto-46523 ERROR Unreadable or malformed configuration, exit ...
FAIL test_gnsrecord_crypto (exit status: 1)

FAIL: test_gnsrecord_serialization
==================================

Nov 20 12:07:33-115630 util-disk-46555 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:33-115679 test_namestore_record_serialization-46555 ERROR Unreadable or malformed configuration, exit ...
FAIL test_gnsrecord_serialization (exit status: 1)

FAIL: test_gnsrecord_block_expiration
=====================================

Nov 20 12:07:33-281664 util-disk-46587 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:33-281713 test-namestore-api-46587 ERROR Unreadable or malformed configuration, exit ...
FAIL test_gnsrecord_block_expiration (exit status: 1)

FAIL: perf_gnsrecord_crypto
===========================

Nov 20 12:07:33-447270 util-disk-46619 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:33-447320 perf-gnsrecord-crypto-46619 ERROR Unreadable or malformed configuration, exit ...
FAIL perf_gnsrecord_crypto (exit status: 1)

============================================
   gnunet 0.11.6: src/json/test-suite.log
============================================

# TOTAL: 2
# PASS:  2
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

===========================================
   gnunet 0.11.6: src/dht/test-suite.log
===========================================

# TOTAL: 4
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  3
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_dht_api
==================

Nov 20 12:09:41-712250 testing-api-3416 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_dht_api (exit status: 1)

FAIL: test_dht_twopeer
======================

Nov 20 12:09:41-883326 util-disk-3448 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:41-883377 test-dht-twopeer-3448 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/dht/test_dht_line.conf', exit ...
FAIL test_dht_twopeer (exit status: 1)

FAIL: test_dht_line
===================

Nov 20 12:09:42-052789 util-disk-3480 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:09:42-052843 test-dht-line-3480 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/dht/test_dht_line.conf', exit ...
FAIL test_dht_line (exit status: 1)

===========================================
   gnunet 0.11.6: src/arm/test-suite.log
===========================================

# TOTAL: 3
# PASS:  0
# SKIP:  1
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_arm_api
==================

Nov 20 12:07:43-371435 util-disk-47820 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:43-371487 test-arm-api-47820 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/arm/test_arm_api_data.conf', exit ...
Nov 20 12:07:43-371495 test-arm-api-47820 ERROR Assertion failed at test_arm_api.c:249. Aborting.
FAIL test_arm_api (exit status: 134)

FAIL: test_exponential_backoff
==============================

Nov 20 12:07:43-867606 util-disk-47852 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:43-867654 test-exponential-backoff-47852 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/arm/test_arm_api_data2.conf', exit ...
Nov 20 12:07:43-867663 test-exponential-backoff-47852 ERROR Assertion failed at test_exponential_backoff.c:325. Aborting.
FAIL test_exponential_backoff (exit status: 134)

SKIP: test_gnunet_service_arm
=============================

Failed to resolve `www.gnu.org', testcase not run.
SKIP test_gnunet_service_arm (exit status: 77)

=============================================
   gnunet 0.11.6: src/regex/test-suite.log
=============================================

# TOTAL: 6
# PASS:  4
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_regex_integration
============================

Nov 20 12:09:50-978121 testing-api-4834 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_regex_integration (exit status: 1)

FAIL: test_regex_api
====================

Nov 20 12:09:53-986475 testing-api-4994 ERROR Hostkeys file not found: /nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet//testing_hostkeys.ecc
FAIL test_regex_api (exit status: 1)

============================================
   gnunet 0.11.6: src/util/test-suite.log
============================================

# TOTAL: 48
# PASS:  38
# SKIP:  1
# XFAIL: 0
# FAIL:  9
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: test_client
=================

Nov 20 12:07:11-252293 util-disk-44406 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:11-252353 test_client-44406 ERROR Malformed configuration file `/build/gnunet-0.11.6/src/util/test_client_data.conf', exit ...
FAIL test_client.nc (exit status: 3)

FAIL: test_client_unix
======================

Nov 20 12:07:11-414702 util-disk-44438 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:11-414749 test_client-44438 ERROR Malformed configuration file `/build/gnunet-0.11.6/src/util/test_client_unix.conf', exit ...
FAIL test_client_unix.nc (exit status: 3)

FAIL: test_configuration
========================

Nov 20 12:07:12-065589 util-disk-44566 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:12-065635 test_configuration-44566 ERROR Assertion failed at test_configuration.c:494.
FAIL test_configuration (exit status: 1)

FAIL: test_mq
=============

Nov 20 12:07:24-533747 util-disk-45366 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:24-533793 test_client-45366 ERROR Malformed configuration file `/build/gnunet-0.11.6/src/util/test_client_data.conf', exit ...
FAIL test_mq (exit status: 1)

FAIL: test_plugin
=================

Nov 20 12:07:25-023373 util-plugin-45462 ERROR `lt_dlopenext' failed for library `libgnunet_plugin_test' with error: file not found
FAIL test_plugin (exit status: 1)

FAIL: test_program
==================

Nov 20 12:07:25-185678 util-disk-45494 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:25-185725 test_program-45494 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/util/test_program_data.conf', exit ...
Nov 20 12:07:25-185738 test_program-45494 ERROR Assertion failed at test_program.c:116. Aborting.
FAIL test_program (exit status: 134)

FAIL: test_resolver_api
=======================

Nov 20 12:07:25-878091 util-os-installation-45558 WARNING `access' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/gnunet/libexec/gnunet-service-resolver' at os_installation.c:938 with error: No such file or directory
Nov 20 12:07:25-878141 test-resolver-api-45558 ERROR Assertion failed at test_resolver_api.c:361. Aborting.
FAIL test_resolver_api.nc (exit status: 134)

FAIL: test_service
==================

Nov 20 12:07:27-978808 util-disk-45654 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:27-978854 test_service-45654 ERROR Malformed configuration file `/build/gnunet-0.11.6/src/util/test_service_data.conf', exit ...
Nov 20 12:07:27-978872 test_service-45654 ERROR Assertion failed at test_service.c:192. Aborting.
FAIL test_service (exit status: 134)

FAIL: test_speedup
==================

Nov 20 12:07:28-834068 util-disk-45750 WARNING `stat' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/share/gnunet/config.d' at disk.c:1258 with error: No such file or directory
Nov 20 12:07:28-834117 test-speedup-45750 ERROR Unreadable or malformed configuration file `/build/gnunet-0.11.6/src/util/test_speedup_data.conf', exit ...
Nov 20 12:07:28-834126 test-speedup-45750 ERROR Execution time in GNUnet time: 0 ms
Nov 20 12:07:28-834133 test-speedup-45750 ERROR Execution time in system time: 0 ms
FAIL test_speedup (exit status: 1)

SKIP: test_os_start_process
===========================

test_gnunet_echo_hello: unknown program 'test_gnunet_echo_hello'
Try 'test_gnunet_echo_hello --help' for more information.
Nov 20 12:07:29-323057 test-os-start-process-45846 ERROR Assertion failed at test_os_start_process.c:91.
Nov 20 12:07:29-323242 util-os-installation-45846 WARNING `access' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/gnunet/libexec/gnunet-service-resolver' at os_installation.c:938 with error: No such file or directory
Nov 20 12:07:29-323252 test-os-start-process-45846 ERROR Failed to launch gnunet-service-resolver. Is your system setup correct?
Nov 20 12:07:29-323278 util-os-installation-45846 WARNING `access' failed on file `/nix/store/al7hjfj791l763spipcx2gkvlqjmk33w-gnunet-0.11.6/gnunet/libexec/gnunet-service-resolver' at os_installation.c:938 with error: No such file or directory
Nov 20 12:07:29-323286 test-os-start-process-45846 ERROR Failed to launch gnunet-service-resolver. Is your system setup correct?
SKIP test_os_start_process (exit status: 77)
```
