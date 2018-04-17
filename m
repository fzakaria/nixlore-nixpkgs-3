From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager-applet does not prompt for wifi passphrase when selecting a new network
Date: Tue, 17 Apr 2018 16:15:38 +0000
Message-ID: <38967.c382052155@nixpkgs.nixlore.dev>
In-Reply-To: <38967@nixpkgs.nixlore.dev>
References: <38967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38967#issuecomment-382052155
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A note in release notes is friendly enough for me.

Other than that, if upstream is unable to reproduce it, we could try to find the offending codepath ourselves.

I tried running `gdb --pid=$(pidof nm-applet)` with
```nix
{
  …
nixpkgs.config.packageOverrides = super: {
    libsecret = enableDebugging (super.libsecret.overrideAttrs (super: {
      patches = [
        (pkgs.writeText "trap.patch" ''
          --- a/libsecret/secret-util.c
          +++ b/libsecret/secret-util.c
          @@ -125,7 +125,7 @@
           	remote = g_dbus_error_get_remote_error (*error);
           	if (remote) {
           		if (g_dbus_error_strip_remote_error (*error)) {
          -			g_message ("Remote error from secret service: %s: %s",
          +			g_error ("Remote error from secret service: %s: %s",
           			           remote, (*error)->message);
           		}
           		g_free (remote);
        '')
      ];
    }));
    networkmanager = enableDebugging super.networkmanager;
    networkmanagerapplet = enableDebugging super.networkmanagerapplet;
  };

  environment.enableDebugInfo = true;

  environment.systemPackages = with pkgs; [
    gdb
  ];
}
```
It trapped correctly after creating the hotspot and typing `continue`. `backtrace` produced the following:
```
#0  0x00007fa9e3311321 in _g_log_abort () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#1  0x00007fa9e33125fb in g_logv () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#2  0x00007fa9e331274f in g_log () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#3  0x00007fa9e2b88f7f in _secret_util_strip_remote_error (error=0x7fff79f1cbe8) at libsecret/secret-util.c:128
#4  0x00007fa9e2b88fa8 in _secret_util_propagate_error (async=async@entry=0x174bc30, error=error@entry=0x7fff79f1cbe8) at libsecret/secret-util.c:113
#5  0x00007fa9e2b853f8 in secret_service_search_for_dbus_paths_finish (self=<optimized out>, result=result@entry=0x174bc30, unlocked=unlocked@entry=0x7fff79f1cbf0, locked=locked@entry=0x0, 
    error=error@entry=0x7fff79f1cbe8) at libsecret/secret-paths.c:583
#6  0x00007fa9e2b7a8ac in on_delete_searched (source=0x15ab5e0, result=0x174bc30, user_data=<optimized out>) at libsecret/secret-methods.c:1627
#7  0x00007fa9e38a4b76 in g_simple_async_result_complete () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#8  0x00007fa9e2b82d33 in on_search_items_complete (source=0x15ab5e0, result=0x7fa9c80045e0, user_data=<optimized out>) at libsecret/secret-paths.c:316
#9  0x00007fa9e38b6c13 in g_task_return_now () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#10 0x00007fa9e38b7636 in g_task_return () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#11 0x00007fa9e38f5fc9 in reply_cb () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#12 0x00007fa9e38b6c13 in g_task_return_now () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#13 0x00007fa9e38b7636 in g_task_return () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#14 0x00007fa9e38eaae9 in g_dbus_connection_call_done () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#15 0x00007fa9e38b6c13 in g_task_return_now () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#16 0x00007fa9e38b6c49 in complete_in_idle_cb () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#17 0x00007fa9e330b7e5 in g_main_context_dispatch () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#18 0x00007fa9e330bbb0 in g_main_context_iterate.isra () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#19 0x00007fa9e330bc3c in g_main_context_iteration () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libglib-2.0.so.0
#20 0x00007fa9e38cc95d in g_application_run () from /nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib/libgio-2.0.so.0
#21 0x00000000004108c7 in main (argc=<optimized out>, argv=<optimized out>) at ../src/main.c:81
```
Unfortunately, it is not very helpful due to all the threads and services. Not sure how to debug it better.
