From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Libsystem: drop 10.10 symbols
Date: Fri, 03 Mar 2017 05:40:38 +0000
Message-ID: <23432.patch.067733d2e5ae@nixpkgs.nixlore.dev>
In-Reply-To: <23432@nixpkgs.nixlore.dev>
References: <23432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432/commits/067733d2e5aee0ffde1ae79017c9cbd3fd8d39f3
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Returns _pselect$1050 to system_kernel_symbols which is needed by
libresolv. 10.10 has _pselect$1050, but in system_c_symbols.
---
 .../Libsystem/symbols/gen_common_symbols.sh   |  2 +-
 .../Libsystem/symbols/system_c_symbols_i386   |  3 ++
 .../Libsystem/symbols/system_c_symbols_x86_64 |  3 ++
 .../symbols/system_kernel_symbols_i386        | 51 +++++++++++++++++++
 .../symbols/system_kernel_symbols_x86_64      | 51 +++++++++++++++++++
 5 files changed, 109 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/gen_common_symbols.sh b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/gen_common_symbols.sh
index 47a7389789fd..e875b8f9fca7 100755
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/gen_common_symbols.sh
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/gen_common_symbols.sh
@@ -3,7 +3,7 @@
 set -e
 set -x
 
-productVersions=( 10.10.5 10.11.6 10.12.6 10.13.2 )
+productVersions=( 10.11.6 10.12.6 10.13.2 )
 lists=( system_c_symbols_i386 system_c_symbols_x86_64 system_kernel_symbols_i386 system_kernel_symbols_x86_64 )
 first="${productVersions[0]}"
 unset -v 'productVersions[0]'
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_c_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_c_symbols_i386
index 79ea107e176c..19cfe0fecdcf 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_c_symbols_i386
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_c_symbols_i386
@@ -238,6 +238,8 @@ __os_assert_log_ctx
 __os_assumes_log
 __os_assumes_log_ctx
 __os_avoid_tail_call
+__os_crash
+__os_crash_callback
 __os_debug_log
 __os_debug_log_error_str
 __putenvp
@@ -271,6 +273,7 @@ __unsetenvp
 __utmpxname
 _a64l
 _abort
+_abort_report_np
 _abs
 _acl_add_flag_np
 _acl_add_perm
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_c_symbols_x86_64 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_c_symbols_x86_64
index e298ae47f72d..ebeb5247b333 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_c_symbols_x86_64
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_c_symbols_x86_64
@@ -234,6 +234,8 @@ __os_assert_log_ctx
 __os_assumes_log
 __os_assumes_log_ctx
 __os_avoid_tail_call
+__os_crash
+__os_crash_callback
 __os_debug_log
 __os_debug_log_error_str
 __putenvp
@@ -265,6 +267,7 @@ __unsetenvp
 __utmpxname
 _a64l
 _abort
+_abort_report_np
 _abs
 _acl_add_flag_np
 _acl_add_perm
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_kernel_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_kernel_symbols_i386
index 1c28b8abe49e..fd8c14bc7674 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_kernel_symbols_i386
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_kernel_symbols_i386
@@ -60,6 +60,7 @@ ___ioctl
 ___iopolicysys
 ___kdebug_trace
 ___kdebug_trace64
+___kdebug_trace_string
 ___kernelVersionNumber
 ___kernelVersionString
 ___kill
@@ -84,6 +85,7 @@ ___mac_set_file
 ___mac_set_link
 ___mac_set_proc
 ___mac_syscall
+___microstackshot
 ___mkdir_extended
 ___mkfifo_extended
 ___mmap
@@ -104,6 +106,7 @@ ___open_extended
 ___open_nocancel
 ___openat
 ___openat_nocancel
+___persona
 ___pipe
 ___poll
 ___poll_nocancel
@@ -112,6 +115,8 @@ ___pread
 ___pread_nocancel
 ___proc_info
 ___process_policy
+___pselect
+___pselect_nocancel
 ___psynch_cvbroad
 ___psynch_cvclrprepost
 ___psynch_cvsignal
@@ -188,6 +193,7 @@ ___sigsuspend
 ___sigsuspend_nocancel
 ___sigwait
 ___socketpair
+___stack_snapshot_with_config
 ___stat64_extended
 ___stat_extended
 ___syscall
@@ -205,6 +211,7 @@ ___wait4
 ___wait4_nocancel
 ___waitid
 ___waitid_nocancel
+___work_interval_ctl
 ___workq_kernreturn
 ___workq_open
 ___write
@@ -440,6 +447,7 @@ _getsockopt
 _getuid
 _getwgroups_np
 _getxattr
+_grab_pgo_data
 _guarded_close_np
 _guarded_kqueue_np
 _guarded_open_dprotected_np
@@ -447,14 +455,17 @@ _guarded_open_np
 _guarded_pwrite_np
 _guarded_write_np
 _guarded_writev_np
+_host_check_multiuser_mode
 _host_create_mach_voucher
 _host_default_memory_manager
 _host_get_UNDServer
+_host_get_atm_diagnostic_flag
 _host_get_boot_info
 _host_get_clock_control
 _host_get_clock_service
 _host_get_exception_ports
 _host_get_io_master
+_host_get_multiuser_config_flags
 _host_get_special_port
 _host_info
 _host_kernel_version
@@ -474,7 +485,9 @@ _host_security_set_task_token
 _host_self
 _host_self_trap
 _host_set_UNDServer
+_host_set_atm_diagnostic_flag
 _host_set_exception_ports
+_host_set_multiuser_config_flags
 _host_set_special_port
 _host_statistics
 _host_statistics64
@@ -488,8 +501,10 @@ _ioctl
 _issetugid
 _kas_info
 _kdebug_trace
+_kdebug_trace_string
 _kevent
 _kevent64
+_kevent_qos
 _kext_request
 _kill
 _kill$UNIX2003
@@ -497,6 +512,12 @@ _kmod_control
 _kmod_create
 _kmod_destroy
 _kmod_get_info
+_kpersona_alloc
+_kpersona_dealloc
+_kpersona_find
+_kpersona_get
+_kpersona_info
+_kpersona_pidinfo
 _kqueue
 _lchown
 _lchown$UNIX2003
@@ -530,6 +551,7 @@ _mach_host_self_
 _mach_init
 _mach_make_memory_entry
 _mach_make_memory_entry_64
+_mach_memory_info
 _mach_memory_object_memory_entry
 _mach_memory_object_memory_entry_64
 _mach_msg
@@ -674,6 +696,7 @@ _munlockall
 _munmap
 _munmap$UNIX2003
 _necp_match_policy
+_netagent_trigger
 _netname_check_in
 _netname_check_out
 _netname_look_up
@@ -714,6 +737,7 @@ _posix_spawn_file_actions_addopen
 _posix_spawn_file_actions_destroy
 _posix_spawn_file_actions_init
 _posix_spawnattr_destroy
+_posix_spawnattr_get_darwin_role_np
 _posix_spawnattr_get_qos_clamp_np
 _posix_spawnattr_getbinpref_np
 _posix_spawnattr_getcpumonitor
@@ -725,7 +749,12 @@ _posix_spawnattr_getprocesstype_np
 _posix_spawnattr_getsigdefault
 _posix_spawnattr_getsigmask
 _posix_spawnattr_init
+_posix_spawnattr_set_darwin_role_np
 _posix_spawnattr_set_importancewatch_port_np
+_posix_spawnattr_set_persona_gid_np
+_posix_spawnattr_set_persona_groups_np
+_posix_spawnattr_set_persona_np
+_posix_spawnattr_set_persona_uid_np
 _posix_spawnattr_set_qos_clamp_np
 _posix_spawnattr_setauditsessionport_np
 _posix_spawnattr_setbinpref_np
@@ -761,8 +790,10 @@ _proc_importance_assertion_begin_with_msg
 _proc_importance_assertion_complete
 _proc_kmsgbuf
 _proc_libversion
+_proc_list_uptrs
 _proc_listallpids
 _proc_listchildpids
+_proc_listcoalitions
 _proc_listpgrppids
 _proc_listpids
 _proc_listpidspath
@@ -808,6 +839,11 @@ _processor_set_statistics
 _processor_set_tasks
 _processor_set_threads
 _processor_start
+_pselect
+_pselect$DARWIN_EXTSN
+_pselect$DARWIN_EXTSN$NOCANCEL
+_pselect$NOCANCEL$UNIX2003
+_pselect$UNIX2003
 _pthread_getugid_np
 _pthread_setugid_np
 _ptrace
@@ -931,6 +967,15 @@ _socket
 _socket_delegate
 _socketpair
 _socketpair$UNIX2003
+_stackshot_capture_with_config
+_stackshot_config_create
+_stackshot_config_dealloc
+_stackshot_config_dealloc_buffer
+_stackshot_config_get_stackshot_buffer
+_stackshot_config_get_stackshot_size
+_stackshot_config_set_flags
+_stackshot_config_set_pid
+_stackshot_config_set_size_hint
 _stat
 _stat$INODE64
 _stat64
@@ -998,6 +1043,7 @@ _thread_depress_abort
 _thread_get_assignment
 _thread_get_exception_ports
 _thread_get_mach_voucher
+_thread_get_register_pointer_values
 _thread_get_special_port
 _thread_get_state
 _thread_info
@@ -1024,6 +1070,7 @@ _undelete
 _unlink
 _unlinkat
 _unmount
+_usrctl
 _utimes
 _vfork
 _vfs_purge
@@ -1069,6 +1116,10 @@ _waitid
 _waitid$NOCANCEL$UNIX2003
 _waitid$UNIX2003
 _watchevent
+_work_interval_create
+_work_interval_destroy
+_work_interval_notify
+_work_interval_notify_simple
 _write
 _write$NOCANCEL$UNIX2003
 _write$UNIX2003
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_kernel_symbols_x86_64 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_kernel_symbols_x86_64
index e3cfc3b42960..5a8a16a459c3 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_kernel_symbols_x86_64
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_kernel_symbols_x86_64
@@ -57,6 +57,7 @@ ___ioctl
 ___iopolicysys
 ___kdebug_trace
 ___kdebug_trace64
+___kdebug_trace_string
 ___kernelVersionNumber
 ___kernelVersionString
 ___kill
@@ -81,6 +82,7 @@ ___mac_set_file
 ___mac_set_link
 ___mac_set_proc
 ___mac_syscall
+___microstackshot
 ___mkdir_extended
 ___mkfifo_extended
 ___mmap
@@ -99,12 +101,15 @@ ___open_extended
 ___open_nocancel
 ___openat
 ___openat_nocancel
+___persona
 ___pipe
 ___poll_nocancel
 ___posix_spawn
 ___pread_nocancel
 ___proc_info
 ___process_policy
+___pselect
+___pselect_nocancel
 ___psynch_cvbroad
 ___psynch_cvclrprepost
 ___psynch_cvsignal
@@ -177,6 +182,7 @@ ___sigsuspend
 ___sigsuspend_nocancel
 ___sigwait
 ___socketpair
+___stack_snapshot_with_config
 ___stat64_extended
 ___stat_extended
 ___syscall
@@ -193,6 +199,7 @@ ___vfork
 ___wait4
 ___wait4_nocancel
 ___waitid_nocancel
+___work_interval_ctl
 ___workq_kernreturn
 ___workq_open
 ___write_nocancel
@@ -411,6 +418,7 @@ _getsockopt
 _getuid
 _getwgroups_np
 _getxattr
+_grab_pgo_data
 _guarded_close_np
 _guarded_kqueue_np
 _guarded_open_dprotected_np
@@ -418,14 +426,17 @@ _guarded_open_np
 _guarded_pwrite_np
 _guarded_write_np
 _guarded_writev_np
+_host_check_multiuser_mode
 _host_create_mach_voucher
 _host_default_memory_manager
 _host_get_UNDServer
+_host_get_atm_diagnostic_flag
 _host_get_boot_info
 _host_get_clock_control
 _host_get_clock_service
 _host_get_exception_ports
 _host_get_io_master
+_host_get_multiuser_config_flags
 _host_get_special_port
 _host_info
 _host_kernel_version
@@ -445,7 +456,9 @@ _host_security_set_task_token
 _host_self
 _host_self_trap
 _host_set_UNDServer
+_host_set_atm_diagnostic_flag
 _host_set_exception_ports
+_host_set_multiuser_config_flags
 _host_set_special_port
 _host_statistics
 _host_statistics64
@@ -459,14 +472,22 @@ _ioctl
 _issetugid
 _kas_info
 _kdebug_trace
+_kdebug_trace_string
 _kevent
 _kevent64
+_kevent_qos
 _kext_request
 _kill
 _kmod_control
 _kmod_create
 _kmod_destroy
 _kmod_get_info
+_kpersona_alloc
+_kpersona_dealloc
+_kpersona_find
+_kpersona_get
+_kpersona_info
+_kpersona_pidinfo
 _kqueue
 _lchown
 _ledger
@@ -497,6 +518,7 @@ _mach_host_self
 _mach_init
 _mach_make_memory_entry
 _mach_make_memory_entry_64
+_mach_memory_info
 _mach_memory_object_memory_entry
 _mach_memory_object_memory_entry_64
 _mach_msg
@@ -633,6 +655,7 @@ _munlock
 _munlockall
 _munmap
 _necp_match_policy
+_netagent_trigger
 _netname_check_in
 _netname_check_out
 _netname_look_up
@@ -671,6 +694,7 @@ _posix_spawn_file_actions_addopen
 _posix_spawn_file_actions_destroy
 _posix_spawn_file_actions_init
 _posix_spawnattr_destroy
+_posix_spawnattr_get_darwin_role_np
 _posix_spawnattr_get_qos_clamp_np
 _posix_spawnattr_getbinpref_np
 _posix_spawnattr_getcpumonitor
@@ -682,7 +706,12 @@ _posix_spawnattr_getprocesstype_np
 _posix_spawnattr_getsigdefault
 _posix_spawnattr_getsigmask
 _posix_spawnattr_init
+_posix_spawnattr_set_darwin_role_np
 _posix_spawnattr_set_importancewatch_port_np
+_posix_spawnattr_set_persona_gid_np
+_posix_spawnattr_set_persona_groups_np
+_posix_spawnattr_set_persona_np
+_posix_spawnattr_set_persona_uid_np
 _posix_spawnattr_set_qos_clamp_np
 _posix_spawnattr_setauditsessionport_np
 _posix_spawnattr_setbinpref_np
@@ -717,8 +746,10 @@ _proc_importance_assertion_begin_with_msg
 _proc_importance_assertion_complete
 _proc_kmsgbuf
 _proc_libversion
+_proc_list_uptrs
 _proc_listallpids
 _proc_listchildpids
+_proc_listcoalitions
 _proc_listpgrppids
 _proc_listpids
 _proc_listpidspath
@@ -764,6 +795,11 @@ _processor_set_statistics
 _processor_set_tasks
 _processor_set_threads
 _processor_start
+_pselect
+_pselect$1050
+_pselect$DARWIN_EXTSN
+_pselect$DARWIN_EXTSN$NOCANCEL
+_pselect$NOCANCEL
 _pthread_getugid_np
 _pthread_setugid_np
 _ptrace
@@ -873,6 +909,15 @@ _sigsuspend$NOCANCEL
 _socket
 _socket_delegate
 _socketpair
+_stackshot_capture_with_config
+_stackshot_config_create
+_stackshot_config_dealloc
+_stackshot_config_dealloc_buffer
+_stackshot_config_get_stackshot_buffer
+_stackshot_config_get_stackshot_size
+_stackshot_config_set_flags
+_stackshot_config_set_pid
+_stackshot_config_set_size_hint
 _stat
 _stat$INODE64
 _stat64
@@ -939,6 +984,7 @@ _thread_depress_abort
 _thread_get_assignment
 _thread_get_exception_ports
 _thread_get_mach_voucher
+_thread_get_register_pointer_values
 _thread_get_special_port
 _thread_get_state
 _thread_info
@@ -965,6 +1011,7 @@ _undelete
 _unlink
 _unlinkat
 _unmount
+_usrctl
 _utimes
 _vfork
 _vfs_purge
@@ -1005,6 +1052,10 @@ _waitevent
 _waitid
 _waitid$NOCANCEL
 _watchevent
+_work_interval_create
+_work_interval_destroy
+_work_interval_notify
+_work_interval_notify_simple
 _write
 _write$NOCANCEL
 _writev
