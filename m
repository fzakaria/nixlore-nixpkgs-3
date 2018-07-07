From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_network-manager:_1.10.6_=E2=86=92_1.12.0?=
Date: Sat, 07 Jul 2018 09:45:03 +0000
Message-ID: <43087.c403203512@nixpkgs.nixlore.dev>
In-Reply-To: <43087@nixpkgs.nixlore.dev>
References: <43087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43087#issuecomment-403203512
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm a segfault when trying to add any VPN connection using nm-applet in Xfce, no matter the presence of the gnome-keyring.

The following messages are logged to journal:
```
Jul 07 09:51:24 nixos xsession[865]: ** Message: 09:51:24.577: Cannot save connection due to error: Invalid setting VPN: remote
Jul 07 09:51:24 nixos kernel: .nm-connection-[1092]: segfault at 0 ip 00007f3858ee0700 sp 00007ffda8ef0988 error 4 in libgtk-3.so.0.2200.30[7f3858dc3000+6f9000]
Jul 07 09:51:24 nixos systemd[1]: Started Process Core Dump (PID 1099/UID 0).
Jul 07 09:51:25 nixos systemd-coredump[1100]: Process 1092 (.nm-connection-) of user 1000 dumped core.
```
And this is the stack trace:
```
#0  0x00007fe496da3700 in gtk_application_impl_window_added () from /nix/store/a0ld9f3i3kn2vk3508726729l7vcfrax-gtk+3-3.22.30/lib/libgtk-3.so.0
#1  0x00007fe496da0798 in gtk_application_window_added () from /nix/store/a0ld9f3i3kn2vk3508726729l7vcfrax-gtk+3-3.22.30/lib/libgtk-3.so.0
#2  0x00007fe4963b4a7d in g_closure_invoke () from /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0/lib/libgobject-2.0.so.0
#3  0x00007fe4963c78de in signal_emit_unlocked_R () from /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0/lib/libgobject-2.0.so.0
#4  0x00007fe4963cfec5 in g_signal_emit_valist () from /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0/lib/libgobject-2.0.so.0
#5  0x00007fe4963d08df in g_signal_emit () from /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0/lib/libgobject-2.0.so.0
#6  0x00000000004261fd in new_editor_cb (list=<optimized out>, new_editor=0x2935010, user_data=<optimized out>) at ../src/connection-editor/main.c:179
#7  0x00007fe4963b7b22 in g_cclosure_marshal_VOID__POINTERv () from /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0/lib/libgobject-2.0.so.0
#8  0x00007fe4963b4cb6 in _g_closure_invoke_va () from /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0/lib/libgobject-2.0.so.0
#9  0x00007fe4963d01af in g_signal_emit_valist () from /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0/lib/libgobject-2.0.so.0
#10 0x00007fe4963d08df in g_signal_emit () from /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0/lib/libgobject-2.0.so.0
#11 0x0000000000424641 in really_add_connection (_dummy=<optimized out>, connection=<optimized out>, user_data=0x2956360) at ../src/connection-editor/nm-connection-list.c:324
#12 0x0000000000418feb in new_connection_result (_dummy=<optimized out>, connection=0x281d4a0, canceled=0, error=0x0, user_data=0x2956360) at ../src/connection-editor/connection-helpers.c:562
#13 0x0000000000444e88 in vpn_type_result_func (_dummy=<optimized out>, connection=<optimized out>, user_data=0x281d320) at ../src/connection-editor/page-vpn.c:223
#14 0x0000000000418feb in new_connection_result (_dummy=<optimized out>, connection=0x281d4a0, canceled=0, error=0x0, user_data=0x281d320) at ../src/connection-editor/connection-helpers.c:562
#15 0x00000000004455f1 in vpn_connection_new (_dummy=_dummy@entry=0x0, parent=parent@entry=0x2956360, detail=<optimized out>, detail@entry=0x2afb680 "org.freedesktop.NetworkManager.openvpn", 
    detail_data=detail_data@entry=0x7ffdc652acd0, connection=<optimized out>, connection@entry=0x0, client=client@entry=0x2992680, result_func=0x418f3d <new_connection_result>, user_data=0x2818cc0)
    at ../src/connection-editor/page-vpn.c:322
#16 0x000000000041aea7 in new_connection_of_type (parent_window=parent_window@entry=0x2956360, detail=detail@entry=0x2afb680 "org.freedesktop.NetworkManager.openvpn", 
    detail_data=detail_data@entry=0x7ffdc652acd0, connection=connection@entry=0x0, client=client@entry=0x2992680, new_func=0x4454b7 <vpn_connection_new>, result_func=0x444e6a <vpn_type_result_func>, 
    user_data=0x281d320) at ../src/connection-editor/connection-helpers.c:583
#17 0x000000000041b284 in new_connection_dialog_full (parent_window=parent_window@entry=0x2956360, client=client@entry=0x2992680, primary_label=<optimized out>, 
    secondary_label=secondary_label@entry=0x45c818 "Select the type of VPN you wish to use for the new connection. If the type of VPN connection you wish to create does not appear in the list, you may not have the correct VPN plugin installed.", type_filter_func=type_filter_func@entry=0x444e97 <vpn_type_filter_func>, result_func=result_func@entry=0x444e6a <vpn_type_result_func>, user_data=0x281d320)
    at ../src/connection-editor/connection-helpers.c:689
#18 0x00000000004456ad in vpn_connection_new (_dummy=_dummy@entry=0x0, parent=parent@entry=0x2956360, detail=detail@entry=0x0, detail_data=detail_data@entry=0x0, connection=connection@entry=0x0, 
    client=client@entry=0x2992680, result_func=0x418f3d <new_connection_result>, user_data=0x281d300) at ../src/connection-editor/page-vpn.c:258
#19 0x000000000041aea7 in new_connection_of_type (parent_window=0x2956360, detail=detail@entry=0x0, detail_data=detail_data@entry=0x0, connection=connection@entry=0x0, client=client@entry=0x2992680, 
    new_func=new_func@entry=0x4454b7 <vpn_connection_new>, result_func=0x42455b <really_add_connection>, user_data=0x2956360) at ../src/connection-editor/connection-helpers.c:583
#20 0x0000000000425715 in nm_connection_list_create (list=0x2956360, ctype=<optimized out>, detail=0x0, import_filename=import_filename@entry=0x0) at ../src/connection-editor/nm-connection-list.c:1049
#21 0x0000000000425ffc in idle_create_connection (user_data=0x7fe478040920) at ../src/connection-editor/main.c:59
#22 0x00007fe4960dadb5 in g_main_context_dispatch () from /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0/lib/libglib-2.0.so.0
#23 0x00007fe4960db180 in g_main_context_iterate.isra () from /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0/lib/libglib-2.0.so.0
#24 0x00007fe4960db20c in g_main_context_iteration () from /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0/lib/libglib-2.0.so.0
#25 0x00007fe49669fc0a in g_application_run () from /nix/store/dkq5gx9xpc7sx1k29kxjhwjk9dq4lkz8-glib-2.56.0/lib/libgio-2.0.so.0
#26 0x00000000004263a2 in main (argc=<optimized out>, argv=<optimized out>) at ../src/connection-editor/main.c:302
```
System configuration
```nix
{ config, pkgs, ... }:

with { inherit (pkgs) enableDebugging; };
{
  environment.systemPackages = with pkgs; [
    gdb
  ];

  nixpkgs.config.packageOverrides = super: {
    networkmanager = enableDebugging super.networkmanager;
    networkmanagerapplet = enableDebugging super.networkmanagerapplet;
  };


  networking.networkmanager.enable = true;
  services.xserver.enable = true;
  services.xserver.libinput.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  # services.gnome3.gnome-keyring.enable = true;
  services.openssh.enable = true;
  environment.enableDebugInfo = true;
  systemd.coredump.enable = true;

  users.extraUsers.guest = {
    isNormalUser = true;
    uid = 1000;
    initialPassword = "";
    extraGroups = ["users" "wheel" "networkmanager"];
    openssh.authorizedKeys.keys = [...];
  };
}
```
