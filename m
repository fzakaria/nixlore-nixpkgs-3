From: "yeetologist" <71173561+yeetologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghelper: init at 1.0.103
Date: Wed, 23 Dec 2026 17:14:24 +0000
Message-ID: <606544.patch.661008b7efcf@nixpkgs.nixlore.dev>
In-Reply-To: <606544@nixpkgs.nixlore.dev>
References: <606544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606544/commits/661008b7efcf32ce696563bdf613aa1d79644b11
X-GitHub-Login: yeetologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Gemini 4 Neon, GPT-6.3 Astra)
---
 pkgs/by-name/gh/ghelper/deps.json             | 252 ++++++++++++++
 .../gh/ghelper/disable-self-update.patch      |  86 +++++
 .../gh/ghelper/fix-gpu-helper-path.patch      |  30 ++
 .../gh/ghelper/harden-udev-rules.patch        |  91 +++++
 .../gh/ghelper/nix-managed-install.patch      | 283 +++++++++++++++
 pkgs/by-name/gh/ghelper/package.nix           | 322 ++++++++++++++++++
 6 files changed, 1064 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghelper/deps.json
 create mode 100644 pkgs/by-name/gh/ghelper/disable-self-update.patch
 create mode 100644 pkgs/by-name/gh/ghelper/fix-gpu-helper-path.patch
 create mode 100644 pkgs/by-name/gh/ghelper/harden-udev-rules.patch
 create mode 100644 pkgs/by-name/gh/ghelper/nix-managed-install.patch
 create mode 100644 pkgs/by-name/gh/ghelper/package.nix

diff --git a/pkgs/by-name/gh/ghelper/deps.json b/pkgs/by-name/gh/ghelper/deps.json
new file mode 100644
index 000000000000..578b07582f11
--- /dev/null
+++ b/pkgs/by-name/gh/ghelper/deps.json
@@ -0,0 +1,252 @@
+[
+  {
+    "pname": "Avalonia",
+    "version": "12.2.0",
+    "hash": "sha256-lvoCi2MdH8n2STO+LBmV/wwkB93/0OEVq053YNmzd78="
+  },
+  {
+    "pname": "Avalonia.Angle.Windows.Natives",
+    "version": "2.1.27548.20260419",
+    "hash": "sha256-dtZ5AQl+kXPRVe/EwrfSyOMSLywuBBUCjrDIhHijhvk="
+  },
+  {
+    "pname": "Avalonia.BuildServices",
+    "version": "12.0.0",
+    "hash": "sha256-7IxHEAmqZD1nl1YE11jrxNsPs7o9UdCM0mJcfkbcr94="
+  },
+  {
+    "pname": "Avalonia.Desktop",
+    "version": "12.2.0",
+    "hash": "sha256-OBgFy6J/8X/QYy+PEuNihgHL52lvYUzCvorwQzv39/w="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop",
+    "version": "12.2.0",
+    "hash": "sha256-JKgxv+VZXxUrvOAdSQvSdNwXVN+ejFionNEM4o6WCzI="
+  },
+  {
+    "pname": "Avalonia.FreeDesktop.AtSpi",
+    "version": "12.2.0",
+    "hash": "sha256-HqjxYgR8zHIi5zRZ29uvSTx0On1rA0fR3wcVHD+WwRg="
+  },
+  {
+    "pname": "Avalonia.HarfBuzz",
+    "version": "12.2.0",
+    "hash": "sha256-57vmnYI8yBBXSuaW/wDO5bIigQnoaF8yYnQzeDx5cPo="
+  },
+  {
+    "pname": "Avalonia.Native",
+    "version": "12.2.0",
+    "hash": "sha256-zejf97A3CvGafzIyx7o+CFSHuXepfblS/zLft0JZyP4="
+  },
+  {
+    "pname": "Avalonia.Remote.Protocol",
+    "version": "12.2.0",
+    "hash": "sha256-dRVzI6VPugeUdNSqxw4Z8WL5xgIOpnPkT9enxoryL1M="
+  },
+  {
+    "pname": "Avalonia.Skia",
+    "version": "12.2.0",
+    "hash": "sha256-lQQyD67iyzhO2b14Kd8mbi7aFfdda39BfJDNQKVKMIo="
+  },
+  {
+    "pname": "Avalonia.Themes.Fluent",
+    "version": "12.2.0",
+    "hash": "sha256-9PLXVUujxFhY06XXzh47zRv1ggpHWYO5tS8vzxHDqhU="
+  },
+  {
+    "pname": "Avalonia.Win32",
+    "version": "12.2.0",
+    "hash": "sha256-mlN6pW4Sozt5TY2Q6sLiZbilUOipbbFHNwqOWeA13Ak="
+  },
+  {
+    "pname": "Avalonia.X11",
+    "version": "12.2.0",
+    "hash": "sha256-1PXqD3f/eiseXiXMQlBS3HB4LEz/YrKXBqtP2j1HufQ="
+  },
+  {
+    "pname": "ExCSS",
+    "version": "4.3.1",
+    "hash": "sha256-nNn5+YEaqKSULhtDsImNEyndU/MHna7VpZNUExmo80o="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "14.2.0",
+    "hash": "sha256-cEkZAAu4L+brtdCtvKYRP6hTt10boEtfAwZBbJsiAww="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "7.3.0.3",
+    "hash": "sha256-1vDIcG1aVwVABOfzV09eAAbZLFJqibip9LaIx5k+JxM="
+  },
+  {
+    "pname": "HarfBuzzSharp",
+    "version": "8.3.1.3",
+    "hash": "sha256-/+ZEhjpOs8B4tMPw3vDyuQqGGZHJEWvy3WaKMaDwmrU="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "14.2.0",
+    "hash": "sha256-fBG1Zump6wSqMkThfcd3pU7T5EL6zoZy9ZZolqhMWME="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Linux",
+    "version": "8.3.1.3",
+    "hash": "sha256-feWOna/8ncvmrq7CxnDczv1facV2poZV5R+OyCtocpU="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "14.2.0",
+    "hash": "sha256-IpegqPf0off+ZVcc+Z8bhnjnwuyEB6XYNtUI0jFO00I="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.macOS",
+    "version": "8.3.1.3",
+    "hash": "sha256-6WKsJ/jF9pHnaWcQvaezc5AV6flu3XsOxQs7i4BGYJs="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
+    "version": "8.3.1.3",
+    "hash": "sha256-arBiI82fXPjAqftqnG7Wc3BRzZ6+vKd7b58vQSWJVk0="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "14.2.0",
+    "hash": "sha256-wj5Q6O56SZWo/oVFrQDssT3//6oXgX0xrDIdTmf5POM="
+  },
+  {
+    "pname": "HarfBuzzSharp.NativeAssets.Win32",
+    "version": "8.3.1.3",
+    "hash": "sha256-WNUQmLWVFSwBKT9x7UdhSz9T2FA7wibvwjuPew/3yUM="
+  },
+  {
+    "pname": "HidSharpCore",
+    "version": "1.3.0",
+    "hash": "sha256-MhNwqDoAM2o7OkAV/MtJJKW++xI4q+uLheJdYIAk5Ls="
+  },
+  {
+    "pname": "LiveChartsCore",
+    "version": "2.2.0",
+    "hash": "sha256-G1tPIkZWvQfK324SoBDgaAeDuqnfrGKcSr86Ntewm/E="
+  },
+  {
+    "pname": "LiveChartsCore.SkiaSharpView",
+    "version": "2.2.0",
+    "hash": "sha256-8Uo7F7XDTUbicb4F3IAShcvpoexn2FqlvfmQ1kWa+s8="
+  },
+  {
+    "pname": "LiveChartsCore.SkiaSharpView.Avalonia",
+    "version": "2.2.0",
+    "hash": "sha256-M29pdvq6TVUzFY5cYuoHPEH1439DkqDLBJ0NcyUas/A="
+  },
+  {
+    "pname": "MicroCom.Runtime",
+    "version": "0.11.7",
+    "hash": "sha256-W5x47+GfRnDDJOnfEgG2743ONPMHhvfXdleFZba0auQ="
+  },
+  {
+    "pname": "ShimSkiaSharp",
+    "version": "5.2.3",
+    "hash": "sha256-ByxOSD1i8uqeHu/yBl9g12Hx2HBeDVm3Yrce96b5+lg="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "2.88.9",
+    "hash": "sha256-jZ/4nVXYJtrz9SBf6sYc/s0FxS7ReIYM4kMkrhZS+24="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "3.119.4",
+    "hash": "sha256-4ypEnTGUXAudFp61vGduHj9YmqtpiI5J1wP9wcOEwXY="
+  },
+  {
+    "pname": "SkiaSharp",
+    "version": "4.148.0",
+    "hash": "sha256-HbeLR5Nc3tBtOoZBSUPXFLrEsznJIj0WiGDu71mD68c="
+  },
+  {
+    "pname": "SkiaSharp.HarfBuzz",
+    "version": "2.88.9",
+    "hash": "sha256-JH8Jr25eftPfq0BztamvxfDcAZtnx/jLRj5DGCS5/G8="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "3.119.4",
+    "hash": "sha256-+uBVQFmxEH73iI5GwgvftUhAHvenpvc5GtT63HQy1Qo="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Linux",
+    "version": "4.148.0",
+    "hash": "sha256-HXm+t5/1Wd16MZaYPJlMjzUkHhhJHid2mwD7MPfWbTs="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "2.88.9",
+    "hash": "sha256-qvGuAmjXGjGKMzOPBvP9VWRVOICSGb7aNVejU0lLe/g="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "3.119.4",
+    "hash": "sha256-9/L1Oc5bujN6pKjW6sJcr1jL3RLt8/Mt3MmClOcwzyw="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.macOS",
+    "version": "4.148.0",
+    "hash": "sha256-2IGAz4c3xV4cHw6H7kK4wWs9PELAnGmqtTRYxbLFTDA="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.WebAssembly",
+    "version": "3.119.4",
+    "hash": "sha256-xLfsWBsFFpv5Qg79GIMi+5CM6YDfcg//oywNlB5Y3J0="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "2.88.9",
+    "hash": "sha256-kP5XM5GgwHGfNJfe4T2yO5NIZtiF71Ddp0pd1vG5V/4="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "3.119.4",
+    "hash": "sha256-WlaYsbTh/cn/6YaN9odNtfpp8hpN52unGgGlQum0M5E="
+  },
+  {
+    "pname": "SkiaSharp.NativeAssets.Win32",
+    "version": "4.148.0",
+    "hash": "sha256-vy7F1FR44BqybBGx/GHw7kjIKpwuwl7BBUaCrtEz/0c="
+  },
+  {
+    "pname": "Svg.Animation",
+    "version": "5.2.3",
+    "hash": "sha256-dNPVKZfoGltIGB0/FjJb7R9gjIMIoZH+JyK7qrBdk3s="
+  },
+  {
+    "pname": "Svg.Controls.Skia.Avalonia",
+    "version": "12.0.0.17",
+    "hash": "sha256-yBjI9GO6UpYNRLs1lIRAA981iP3ozgKOi0tO7dxpWVM="
+  },
+  {
+    "pname": "Svg.Custom",
+    "version": "5.2.3",
+    "hash": "sha256-fbcYHwIGagcAkrf2c2l1YX+Q0Un/lOSg9S3yoegQowc="
+  },
+  {
+    "pname": "Svg.Model",
+    "version": "5.2.3",
+    "hash": "sha256-YSZVS1/IO+ek/VKuIZ39DqEZsJMHZEDWN4WbuC+VfKU="
+  },
+  {
+    "pname": "Svg.SceneGraph",
+    "version": "5.2.3",
+    "hash": "sha256-0g3/jeSZpN1JQapVCQuCmwQVBk5oB/zvqFG5GQkZpu4="
+  },
+  {
+    "pname": "Svg.Skia",
+    "version": "5.2.3",
+    "hash": "sha256-0lV4e3V/HeMzr/YCeVbvn7xzrsPrgJNJxOraUBnq0aI="
+  },
+  {
+    "pname": "Tmds.DBus.Protocol",
+    "version": "0.94.1",
+    "hash": "sha256-T3HQasQOcl/7zxt5hT3ZMhhpWoTyPTb6/IX0d6TJWA8="
+  }
+]
diff --git a/pkgs/by-name/gh/ghelper/disable-self-update.patch b/pkgs/by-name/gh/ghelper/disable-self-update.patch
new file mode 100644
index 000000000000..e048e8f51c9f
--- /dev/null
+++ b/pkgs/by-name/gh/ghelper/disable-self-update.patch
@@ -0,0 +1,86 @@
+diff --git a/src/Helpers/AppUpdate.cs b/src/Helpers/AppUpdate.cs
+index 3a91f4b..f2b6a66 100644
+--- a/src/Helpers/AppUpdate.cs
++++ b/src/Helpers/AppUpdate.cs
+@@ -10,7 +10,7 @@ public static class AppUpdate
+     public readonly record struct Release(string Version, string DownloadUrl, string PageUrl);
+ 
+     /// <summary>Off by default. NixOS updates through nixos-rebuild, which installs the latest release.</summary>
+-    public static bool BetaChannel => AppConfig.Is("beta_channel") && !Platform.Linux.NixOS.IsNixOS;
++    public static bool BetaChannel => AppConfig.Is("beta_channel") && !Platform.Linux.NixOS.IsNixManaged;
+ 
+     /// <summary>The newest release of the channel, and if a build of version current gets it. getJson reads a GitHub API URL.</summary>
+     public static async Task<(Release Latest, bool IsNewer)> CheckAsync(
+diff --git a/src/UI/Views/ExtraWindow.axaml.cs b/src/UI/Views/ExtraWindow.axaml.cs
+index 6e56957..f631248 100644
+--- a/src/UI/Views/ExtraWindow.axaml.cs
++++ b/src/UI/Views/ExtraWindow.axaml.cs
+@@ -176,7 +176,7 @@ public partial class ExtraWindow : Window
+         InitNvidiaPowerdBattery();
+         InitRenderModeCombo();
+         // NixOS updates through nixos-rebuild, which installs the latest release.
+-        rowBetaChannel.IsVisible = !NixOS.IsNixOS;
++        rowBetaChannel.IsVisible = !NixOS.IsNixManaged;
+         checkHoverHelp.Content = HoverHelp.ToggleLabel;
+ 
+         // System Tray Icons
+diff --git a/src/UI/Views/UpdatesWindow.axaml.cs b/src/UI/Views/UpdatesWindow.axaml.cs
+index ad9ad57..ef64b9c 100644
+--- a/src/UI/Views/UpdatesWindow.axaml.cs
++++ b/src/UI/Views/UpdatesWindow.axaml.cs
+@@ -85,7 +85,8 @@ public partial class UpdatesWindow : Window
+         // NixOS: removal is declarative (services.ghelper.enable = false +
+         // rebuild, or install-local.sh --uninstall); the in-app uninstall
+         // can't remove module-managed files, so hide it.
+-        buttonSysFilesUninstall.IsVisible = !Platform.Linux.NixOS.IsNixOS;
++        buttonSysFilesFix.IsVisible = !Platform.Linux.NixOS.IsNixManaged;
++        buttonSysFilesUninstall.IsVisible = !Platform.Linux.NixOS.IsNixManaged;
+     }
+ 
+     private void ButtonRefresh_Click(object? sender, RoutedEventArgs e)
+@@ -569,10 +570,22 @@ public partial class UpdatesWindow : Window
+ 
+         // Check for G-Helper Linux self-update
+         panelSelfUpdate.Children.Clear();
+-        panelSelfUpdate.Children.Add(labelSelfUpdateStatus);
+-        labelSelfUpdateStatus.Text = Labels.Get("checking_updates");
+-        labelSelfUpdateStatus.Foreground = ColorDim;
+-        Task.Run(async () => await CheckSelfUpdateAsync());
++        if (Platform.Linux.NixOS.IsNixManaged)
++        {
++            panelSelfUpdate.Children.Add(new TextBlock
++            {
++                Text = $"v{Helpers.AppConfig.AppVersion} (managed by Nix)",
++                Foreground = ColorDim,
++                FontSize = 12,
++            });
++        }
++        else
++        {
++            panelSelfUpdate.Children.Add(labelSelfUpdateStatus);
++            labelSelfUpdateStatus.Text = Labels.Get("checking_updates");
++            labelSelfUpdateStatus.Foreground = ColorDim;
++            Task.Run(async () => await CheckSelfUpdateAsync());
++        }
+ 
+         if (isLenovo)
+         {
+@@ -714,6 +727,9 @@ public partial class UpdatesWindow : Window
+ 
+     internal static async Task DownloadAndInstallUpdate(string downloadUrl, Button btn)
+     {
++        if (Platform.Linux.NixOS.IsNixManaged)
++            return;
++
+         // NixOS: the binary is in the read-only /nix/store and can't be
+         // replaced in place; a generic binary wouldn't run anyway. Updating
+         // goes through nixos-rebuild instead - see RunNixOSUpdate.
+@@ -1421,7 +1437,7 @@ public partial class UpdatesWindow : Window
+ 
+     public static void CheckForUpdateAtStartup(Window owner)
+     {
+-        if (Helpers.AppConfig.Is("skip_update_prompt"))
++        if (Platform.Linux.NixOS.IsNixManaged || Helpers.AppConfig.Is("skip_update_prompt"))
+             return;
+ 
+         Task.Run(async () =>
diff --git a/pkgs/by-name/gh/ghelper/fix-gpu-helper-path.patch b/pkgs/by-name/gh/ghelper/fix-gpu-helper-path.patch
new file mode 100644
index 000000000000..9666548d8df4
--- /dev/null
+++ b/pkgs/by-name/gh/ghelper/fix-gpu-helper-path.patch
@@ -0,0 +1,30 @@
+diff --git a/vendor/gpu-helper/gpu-helper.c b/vendor/gpu-helper/gpu-helper.c
+index b082e1a..62a20e5 100644
+--- a/vendor/gpu-helper/gpu-helper.c
++++ b/vendor/gpu-helper/gpu-helper.c
+@@ -218,7 +218,11 @@ void run_cmd(char *const argv[])
+ int main(int argc, char **argv)
+ {
+     /* Stable PATH for execvp regardless of caller environment. */
+-    setenv("PATH", "/usr/sbin:/usr/bin:/sbin:/bin", 1);
++#ifdef GH_NIX_PATH
++    setenv("PATH", GH_NIX_PATH ":/run/current-system/sw/bin:/usr/sbin:/usr/bin:/sbin:/bin", 1);
++#else
++    setenv("PATH", "/run/current-system/sw/bin:/usr/sbin:/usr/bin:/sbin:/bin", 1);
++#endif
+     openlog("gpu-helper", LOG_PID, LOG_DAEMON);
+ 
+     if (argc >= 2)
+diff --git a/vendor/gpu-helper/lsm_ops.c b/vendor/gpu-helper/lsm_ops.c
+index cc6b59f..22252c6 100644
+--- a/vendor/gpu-helper/lsm_ops.c
++++ b/vendor/gpu-helper/lsm_ops.c
+@@ -78,7 +78,7 @@ static int have_tool(const char *tool)
+ #ifdef GH_LSM_TEST
+     return strcmp(tool, "update-grub") == 0;
+ #endif
+-    const char *dirs[] = {"/usr/sbin", "/usr/bin", "/sbin", "/bin", NULL};
++    const char *dirs[] = {"/run/current-system/sw/bin", "/usr/sbin", "/usr/bin", "/sbin", "/bin", NULL};
+     char path[PATH_BUF_SIZE];
+     for (int i = 0; dirs[i]; i++)
+     {
diff --git a/pkgs/by-name/gh/ghelper/harden-udev-rules.patch b/pkgs/by-name/gh/ghelper/harden-udev-rules.patch
new file mode 100644
index 000000000000..312e7be2c81d
--- /dev/null
+++ b/pkgs/by-name/gh/ghelper/harden-udev-rules.patch
@@ -0,0 +1,91 @@
+diff --git a/install/90-ghelper.rules b/install/90-ghelper.rules
+index aa3c656..8800b45 100644
+--- a/install/90-ghelper.rules
++++ b/install/90-ghelper.rules
+@@ -98,12 +98,12 @@ SUBSYSTEM=="i2c-dev", TAG+="uaccess", GROUP="input", MODE="0660"
+ 
+ # The touchpad evdev node is opened read/write so the driver can grab it
+ # while the illuminated NumberPad is active.
+-SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ASUE* Touchpad", MODE="0666"
+-SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ASUP* Touchpad", MODE="0666"
+-SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ASUF* Touchpad", MODE="0666"
+-SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ASCF* Touchpad", MODE="0666"
+-SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ASCP* Touchpad", MODE="0666"
+-SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ELAN* Touchpad", MODE="0666"
++SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ASUE* Touchpad", TAG+="uaccess", GROUP="input", MODE="0660"
++SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ASUP* Touchpad", TAG+="uaccess", GROUP="input", MODE="0660"
++SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ASUF* Touchpad", TAG+="uaccess", GROUP="input", MODE="0660"
++SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ASCF* Touchpad", TAG+="uaccess", GROUP="input", MODE="0660"
++SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ASCP* Touchpad", TAG+="uaccess", GROUP="input", MODE="0660"
++SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ELAN* Touchpad", TAG+="uaccess", GROUP="input", MODE="0660"
+ 
+ #@section asus
+ 
+@@ -236,23 +236,19 @@ SUBSYSTEM=="hwmon", ATTR{name}=="asus_custom_fan_curve", \
+   RUN+="/bin/sh -c 'for f in /sys/class/hwmon/%k/pwm*_enable; do [ ! -f \"$$f\" ] || chmod 0666 \"$$f\"; done'"
+ 
+ # ── ASUS input devices (hotkeys) ──
+-# Grant read access to event devices so non-root can receive Fn-key events.
+-# MODE=0666 is used instead of TAG+="uaccess" because uaccess relies on
+-# systemd-logind seat detection which is unreliable on Fedora Atomic/Bazzite.
+-SUBSYSTEM=="input", ATTRS{name}=="Asus WMI hotkeys", MODE="0666"
++# Grant seated-user (uaccess) and input-group access to event devices.
++SUBSYSTEM=="input", ATTRS{name}=="Asus WMI hotkeys", TAG+="uaccess", GROUP="input", MODE="0660"
+ # USB ASUS HID input devices — covers "Asus Keyboard", "ITE Tech. Inc. ITE Device(8910)", etc.
+-SUBSYSTEM=="input", KERNEL=="event*", ATTRS{id/vendor}=="0b05", MODE="0666"
++SUBSYSTEM=="input", KERNEL=="event*", ATTRS{id/vendor}=="0b05", TAG+="uaccess", GROUP="input", MODE="0660"
+ 
+ # ── ASUS HID devices (AURA RGB keyboard control) ──
+-# Grant read/write access to ASUS HID raw devices for non-root AURA control.
++# Grant seated-user (uaccess) and input-group access to ASUS HID raw devices.
+ # USB-HID: match via USB parent's idVendor attribute
+-SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0b05", MODE="0666"
+-SUBSYSTEM=="usb", ATTRS{idVendor}=="0b05", MODE="0666"
++SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0b05", TAG+="uaccess", GROUP="input", MODE="0660"
++SUBSYSTEM=="usb", ATTRS{idVendor}=="0b05", TAG+="uaccess", MODE="0660"
+ # I2C-HID: ASUS keyboards connected via I2C (e.g., FA608PP: ITE51368:00 0B05:19B6)
+-# have no USB parent, so ATTRS{idVendor} won't match. Match via the HID device
+-# uevent which contains the vendor ID in HID_ID field.
+-SUBSYSTEM=="hidraw", ACTION=="add", \
+-  RUN+="/bin/sh -c '! grep -q 00000B05 /sys%p/device/uevent 2>/dev/null || chmod 0666 /dev/%k'"
++# have no USB parent, so match via the HID parent device's bus:vid:pid kernel name.
++SUBSYSTEM=="hidraw", SUBSYSTEMS=="hid", KERNELS=="*:0B05:*", TAG+="uaccess", GROUP="input", MODE="0660"
+ 
+ # ── ASUS firmware-attributes (asus-armoury, kernel 6.8+) ──
+ # On newer kernels, ASUS WMI attributes move to firmware-attributes.
+@@ -318,12 +314,12 @@ ACTION=="add|change", SUBSYSTEM=="module", KERNEL=="lenovo_wmi_other", \
+ 
+ # Lenovo 4-zone / Spectrum RGB keyboards: ITE USB HID (VID 0x048D).
+ # Same access pattern as the ASUS 0b05 rule above.
+-SUBSYSTEM=="hidraw", ATTRS{idVendor}=="048d", MODE="0666"
++SUBSYSTEM=="hidraw", ATTRS{idVendor}=="048d", TAG+="uaccess", GROUP="input", MODE="0660"
+ 
+ # Lenovo extra-button input devices (Novo button, refresh-rate key, camera
+ # lens cover switch) - the app's evdev reader needs read access.
+-SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="Ideapad extra buttons", MODE="0666"
+-SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="Lenovo WMI Camera Button", MODE="0666"
++SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="Ideapad extra buttons", TAG+="uaccess", GROUP="input", MODE="0660"
++SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="Lenovo WMI Camera Button", TAG+="uaccess", GROUP="input", MODE="0660"
+ 
+ # Lenovo status LEDs the app may drive (fnlock sync; micmute/mute via
+ # lenovo-wmi-hotkey-utilities, kernel 6.14+)
+@@ -334,17 +330,8 @@ SUBSYSTEM=="leds", KERNEL=="platform::fnlock|platform::micmute|platform::mute",
+ 
+ # ── Logitech HID++ peripherals (mice, receivers) ──
+ # USB-connected Logitech receivers and devices (VID 046d)
+-SUBSYSTEM=="hidraw", ATTRS{idVendor}=="046d", MODE="0666"
++SUBSYSTEM=="hidraw", ATTRS{idVendor}=="046d", TAG+="uaccess", GROUP="input", MODE="0660"
+ # Bluetooth-connected Logitech devices (bus type 0005 = BT, VID 046D).
+ # BT HID devices have no USB parent, so ATTRS{idVendor} won't match.
+ # Match via KERNELS which includes the HID_ID "bus:vid:pid" path component.
+-SUBSYSTEM=="hidraw", KERNELS=="0005:046D:*", MODE="0666"
+-
+-#@section compat0666
+-
+-# Compatibility: historical world-writable device nodes.
+-# Overrides the uaccess/0660 rules above (later rules win). Installed by
+-# plain-copy script installs, and by the app only when the config key
+-# "udev_0666_fallback" is set (distros where logind seat/uaccess is broken).
+-KERNEL=="uinput", OPTIONS+="static_node=uinput", MODE="0666"
+-SUBSYSTEM=="i2c-dev", MODE="0666"
++SUBSYSTEM=="hidraw", KERNELS=="0005:046D:*", TAG+="uaccess", GROUP="input", MODE="0660"
diff --git a/pkgs/by-name/gh/ghelper/nix-managed-install.patch b/pkgs/by-name/gh/ghelper/nix-managed-install.patch
new file mode 100644
index 000000000000..559ce604eddd
--- /dev/null
+++ b/pkgs/by-name/gh/ghelper/nix-managed-install.patch
@@ -0,0 +1,283 @@
+diff --git a/src/App.axaml.cs b/src/App.axaml.cs
+index c9521a7..9d9d83d 100644
+--- a/src/App.axaml.cs
++++ b/src/App.axaml.cs
+@@ -245,7 +245,7 @@ public class App : Application
+             // Warn if udev rules are not installed (sysfs writes will fail).
+             // NixOS: the module provides udev rules via services.udev.packages.
+             if (!Platform.Linux.NixOS.SkipUdevWarning
+-                && !File.Exists("/etc/udev/rules.d/90-ghelper.rules"))
++                && Platform.Linux.NixOS.InstalledUdevRulePath() == null)
+             {
+                 Logger.WriteLine("WARNING: udev rules not installed - sysfs writes will fail. Run install.sh for full functionality.");
+                 System?.ShowNotification(Labels.Get("setup_required"),
+diff --git a/src/Helpers/Diagnostics.cs b/src/Helpers/Diagnostics.cs
+index 1dcaa64..06d5f03 100644
+--- a/src/Helpers/Diagnostics.cs
++++ b/src/Helpers/Diagnostics.cs
+@@ -1512,16 +1512,17 @@ public static class Diagnostics
+     {
+         sb.AppendLine("--- Install State ---");
+ 
+-        var udevExists = File.Exists("/etc/udev/rules.d/90-ghelper.rules");
++        var udevPath = Platform.Linux.NixOS.InstalledUdevRulePath();
++        var udevExists = udevPath != null;
+         sb.AppendLine($"  udev rules: {(udevExists ? "installed" : "NOT FOUND")}");
+ 
+-        if (udevExists)
++        if (udevPath != null)
+         {
+             var udevVersion = "unknown";
+             try
+             {
+                 // Read first 5 lines to find version comment
+-                foreach (var line in File.ReadLines("/etc/udev/rules.d/90-ghelper.rules").Take(5))
++                foreach (var line in File.ReadLines(udevPath).Take(5))
+                 {
+                     if (line.StartsWith("# Version:"))
+                     {
+diff --git a/src/Helpers/NativeLibExtractor.cs b/src/Helpers/NativeLibExtractor.cs
+index b077840..5985eb8 100644
+--- a/src/Helpers/NativeLibExtractor.cs
++++ b/src/Helpers/NativeLibExtractor.cs
+@@ -137,6 +137,13 @@ public static class NativeLibExtractor
+     /// </summary>
+     public static string? FindTool(string toolName)
+     {
++        if (Platform.Linux.NixOS.IsNixManaged)
++        {
++            var nixPath = FindToolOnPath(toolName);
++            if (nixPath != null)
++                return nixPath;
++        }
++
+         var extracted = ExtractFromResources(toolName);
+         if (extracted != null)
+             return extracted;
+@@ -148,6 +155,16 @@ public static class NativeLibExtractor
+             return cached;
+         }
+ 
++        var onPath = FindToolOnPath(toolName);
++        if (onPath != null)
++            return onPath;
++
++        Logger.WriteLine($"NativeLibExtractor: FindTool({toolName}) not found");
++        return null;
++    }
++
++    private static string? FindToolOnPath(string toolName)
++    {
+         try
+         {
+             var psi = new ProcessStartInfo
+@@ -175,7 +192,6 @@ public static class NativeLibExtractor
+             Logger.WriteLine($"NativeLibExtractor: FindTool({toolName}) PATH lookup failed: {ex.Message}");
+         }
+ 
+-        Logger.WriteLine($"NativeLibExtractor: FindTool({toolName}) not found");
+         return null;
+     }
+ 
+diff --git a/src/Install/Installer.cs b/src/Install/Installer.cs
+index 884eb40..79b151b 100644
+--- a/src/Install/Installer.cs
++++ b/src/Install/Installer.cs
+@@ -526,7 +526,7 @@ public static partial class Installer
+         // NixOS: files live at Nix-provided locations (PATH, system profile,
+         // declarative udev/sudoers/modules) instead of the FHS paths. Verify
+         // those instead of the hardcoded Dest so the panel reflects reality.
+-        if (Platform.Linux.NixOS.IsNixOS)
++        if (Platform.Linux.NixOS.IsNixManaged)
+             return ComputeStateNixOS(f);
+ 
+         // Capability-gated files (e.g. the GPU boot service on iGPU-only hardware)
+@@ -635,9 +635,8 @@ public static partial class Installer
+                     ? FileState.Ok : FileState.Missing;
+ 
+             case "udev_rules":
+-                // Module ships these via services.udev.packages (symlink into
+-                // /etc/udev/rules.d from the read-only store).
+-                return File.Exists(Platform.Linux.NixOS.UdevRulePath)
++                // Package ships 70-ghelper.rules (also accept legacy 90-ghelper.rules).
++                return Platform.Linux.NixOS.InstalledUdevRulePath() != null
+                     ? FileState.Ok : FileState.Missing;
+ 
+             case "sudoers":
+@@ -689,7 +688,7 @@ public static partial class Installer
+         "ryzenadj" => Platform.Linux.NixOS.ResolveRyzenadj() ?? f.Dest,
+         "desktop" => Platform.Linux.NixOS.DesktopFilePath() ?? f.Dest,
+         "icon" => Platform.Linux.NixOS.IconFilePath() ?? f.Dest,
+-        "udev_rules" => f.Dest,   // real (store symlink into /etc)
++        "udev_rules" => Platform.Linux.NixOS.InstalledUdevRulePath() ?? Platform.Linux.NixOS.UdevRulePath,
+         "autostart" => f.Dest,   // real (user dir)
+         "sudoers" => "security.sudo.extraRules (declarative)",
+         "kernel_modules" => "boot.kernelModules (uinput, i2c-dev)",
+@@ -771,7 +770,7 @@ public static partial class Installer
+         // NixOS: the sudoers rule references the nix store paths. The resolvers
+         // already return the store path (symlink followed), which is what the
+         // app invokes and what the NOPASSWD rule grants - match against those.
+-        if (Platform.Linux.NixOS.IsNixOS)
++        if (Platform.Linux.NixOS.IsNixManaged)
+         {
+             gpuHelperPath = Platform.Linux.NixOS.ResolveGpuHelper() ?? gpuHelperPath;
+             blockHelperPath = Platform.Linux.NixOS.ResolveGpuBlockHelper() ?? blockHelperPath;
+@@ -899,7 +898,8 @@ public static partial class Installer
+     /// whose state is "Not verified" (e.g. the unreadable sudoers rule) is
+     /// included so the per-row buttons collectively match the global fix.</summary>
+     private static bool IsRepairable(FileResult r)
+-        => IsProblem(r.State) || (r.State == FileState.Unknown && r.File.RootRequired);
++        => !(Platform.Linux.NixOS.IsNixManaged && r.File.RootRequired)
++           && (IsProblem(r.State) || (r.State == FileState.Unknown && r.File.RootRequired));
+ 
+     // Apply (user-side orchestration: one pkexec for everything root)
+     public static Task<(bool ok, int changed, bool cancelled)> ApplyAsync()
+@@ -914,7 +914,7 @@ public static partial class Installer
+     {
+         // A distro package cannot be installed from here; its row shows the command.
+         _manualLeft = todo.Any(f => f.External);
+-        todo = todo.Where(f => !f.External).ToList();
++        todo = todo.Where(f => !f.External && !(Platform.Linux.NixOS.IsNixManaged && f.RootRequired)).ToList();
+         if (todo.Count == 0)
+             return (true, 0, false);
+ 
+@@ -1925,7 +1925,7 @@ public static partial class Installer
+         if (showPath && note == null && command == null)
+             info.Children.Add(new TextBlock
+             {
+-                Text = Platform.Linux.NixOS.IsNixOS ? DisplayPathNixOS(r.File) : r.File.Dest,
++                Text = Platform.Linux.NixOS.IsNixManaged ? DisplayPathNixOS(r.File) : r.File.Dest,
+                 FontSize = 10,
+                 Foreground = new SolidColorBrush(Color.Parse("#888888")),
+                 FontFamily = new FontFamily("monospace"),
+@@ -2005,7 +2005,7 @@ public static partial class Installer
+         // are mutually exclusive (a row is either a problem or OK).
+         // NixOS: files are module-managed (declarative); per-file removal can't
+         // work (read-only /etc, or only deletes a non-existent FHS path), so hide.
+-        if (onRemove != null && r.State == FileState.Ok && !Platform.Linux.NixOS.IsNixOS && CanRemove(r.File))
++        if (onRemove != null && r.State == FileState.Ok && !Platform.Linux.NixOS.IsNixManaged && CanRemove(r.File))
+         {
+             var remove = new Button
+             {
+diff --git a/src/Platform/Linux/NixOS.cs b/src/Platform/Linux/NixOS.cs
+index 7022962..3578dc9 100644
+--- a/src/Platform/Linux/NixOS.cs
++++ b/src/Platform/Linux/NixOS.cs
+@@ -13,8 +13,21 @@ public static class NixOS
+     /// <summary>True when running on NixOS (/etc/NIXOS marker).</summary>
+     public static bool IsNixOS => _detected ??= File.Exists("/etc/NIXOS");
+ 
+-    /// <summary>The udev rules file the module ships (store symlink under /etc).</summary>
+-    public const string UdevRulePath = "/etc/udev/rules.d/90-ghelper.rules";
++    /// <summary>True when running from the immutable Nix store (on NixOS or any Linux distro).</summary>
++    public static bool IsNixManaged =>
++        IsNixOS || (Environment.ProcessPath ?? "").StartsWith("/nix/store/", StringComparison.Ordinal);
++
++    /// <summary>The udev rules file the package ships (store symlink under /etc).</summary>
++    public const string UdevRulePath = "/etc/udev/rules.d/70-ghelper.rules";
++
++    /// <summary>Legacy udev rules path for backwards compatibility with older installs.</summary>
++    public const string LegacyUdevRulePath = "/etc/udev/rules.d/90-ghelper.rules";
++
++    /// <summary>Returns the installed udev rules path (70-ghelper.rules or legacy 90-ghelper.rules), or null.</summary>
++    public static string? InstalledUdevRulePath() =>
++        File.Exists(UdevRulePath) ? UdevRulePath
++        : File.Exists(LegacyUdevRulePath) ? LegacyUdevRulePath
++        : null;
+ 
+     /// <summary>The .desktop entry the package installs into the system profile,
+     /// or null if absent.</summary>
+@@ -85,64 +98,62 @@ public static class NixOS
+     /// </summary>
+     public static string? ResolveGpuHelper()
+     {
+-        if (!IsNixOS)
++        if (!IsNixManaged)
+             return null;
+         return WhichCached("gpu-helper", ref _gpuHelper);
+     }
+ 
+     /// <summary>
+-    /// Resolve gpu-block-helper.sh path on NixOS. The nixos/ module
+-    /// puts it on PATH. Returns null if not found.
++    /// Resolve gpu-block-helper.sh path on Nix-managed installs. The package
++    /// wrapper puts it on PATH. Returns null if not found.
+     /// </summary>
+     public static string? ResolveGpuBlockHelper()
+     {
+-        if (!IsNixOS)
++        if (!IsNixManaged)
+             return null;
+         return WhichCached("gpu-block-helper.sh", ref _gpuBlockHelper);
+     }
+ 
+     /// <summary>
+-    /// Resolve ryzenadj path on NixOS. The nixos/ module adds the
++    /// Resolve ryzenadj path on Nix-managed installs. The package wrapper adds
+     /// nixpkgs ryzenadj to PATH. Returns null if not found.
+     /// </summary>
+     public static string? ResolveRyzenadj()
+     {
+-        if (!IsNixOS)
++        if (!IsNixManaged)
+             return null;
+         return WhichCached("ryzenadj", ref _ryzenadj);
+     }
+ 
+     /// <summary>
+-    /// Stable launcher exec for .desktop files on NixOS. Nix store
++    /// Stable launcher exec for .desktop files on Nix-managed installs. Nix store
+     /// paths change on every rebuild so autostart entries that embed
+-    /// them break. Return "ghelper" (on PATH via the module) instead.
++    /// them break. Return "ghelper" instead.
+     /// </summary>
+     public static string? StableLauncherExec()
+     {
+-        if (!IsNixOS)
++        if (!IsNixManaged)
+             return null;
+         return "ghelper";
+     }
+ 
+     /// <summary>
+-    /// True when the self-install prompt should be skipped. On NixOS
+-    /// the /etc paths are read-only store symlinks; system files are
+-    /// managed declaratively by the nixos/ module.
++    /// True when the self-install prompt should be skipped. On Nix-managed
++    /// installs the binary lives in the read-only /nix/store.
+     /// </summary>
+-    public static bool SkipSelfInstall => IsNixOS;
++    public static bool SkipSelfInstall => IsNixManaged;
+ 
+     /// <summary>
+     /// True when the udev-not-installed warning should be suppressed.
+-    /// The nixos/ module provides udev rules via services.udev.packages.
++    /// Nix-managed installs should not prompt users to run install.sh.
+     /// </summary>
+-    public static bool SkipUdevWarning => IsNixOS;
++    public static bool SkipUdevWarning => IsNixManaged;
+ 
+     /// <summary>
+-    /// True when the Installer integrity panel should report root-owned
+-    /// managed files as NotApplicable (managed by the nix module, not
+-    /// by the binary's self-install).
++    /// True when the Installer integrity panel should treat root-owned
++    /// managed files as externally managed rather than self-installed.
+     /// </summary>
+-    public static bool ManagedByModule => IsNixOS;
++    public static bool ManagedByModule => IsNixManaged;
+ 
+     /// <summary>
+     /// Resolve a command to its PATH location (symlink NOT followed - returns
+@@ -210,6 +221,11 @@ public static class NixOS
+         // The current system profile (where systemPackages land)
+         yield return "/run/current-system/sw";
+ 
++        // Package store root ($out/lib/ghelper/ghelper -> $out)
++        var exeDir = Path.GetDirectoryName(Environment.ProcessPath);
++        if (!string.IsNullOrEmpty(exeDir) && exeDir.StartsWith("/nix/store/", StringComparison.Ordinal))
++            yield return Path.GetFullPath(Path.Combine(exeDir, "..", ".."));
++
+         // XDG_DATA_DIRS entries minus the trailing /share (we append it)
+         var xdg = Environment.GetEnvironmentVariable("XDG_DATA_DIRS");
+         if (!string.IsNullOrEmpty(xdg))
diff --git a/pkgs/by-name/gh/ghelper/package.nix b/pkgs/by-name/gh/ghelper/package.nix
new file mode 100644
index 000000000000..00e3e941848d
--- /dev/null
+++ b/pkgs/by-name/gh/ghelper/package.nix
@@ -0,0 +1,322 @@
+{
+  lib,
+  stdenv,
+  buildDotnetModule,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  addDriverRunpath,
+  clang,
+  coreutils,
+  dbus,
+  desktop-file-utils,
+  expat,
+  fontconfig,
+  freetype,
+  glib,
+  icu,
+  kmod,
+  libbpf,
+  libglvnd,
+  libice,
+  libsm,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxext,
+  libxfixes,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  libxrender,
+  nix-update-script,
+  openssl,
+  pciutils,
+  pipewire,
+  pkg-config,
+  runtimeShell,
+  ryzenadj,
+  systemd,
+  testers,
+  udevCheckHook,
+  util-linux,
+  wayland,
+  which,
+  wlr-randr,
+  xdg-utils,
+  xrandr,
+  zlib,
+}:
+
+let
+  runtimeLibs = [
+    (lib.getLib stdenv.cc.cc)
+    dbus
+    expat
+    fontconfig
+    freetype
+    glib
+    icu
+    libglvnd
+    libice
+    libsm
+    libx11
+    libxcb
+    libxcursor
+    libxext
+    libxfixes
+    libxi
+    libxinerama
+    libxkbcommon
+    libxrandr
+    libxrender
+    openssl
+    pipewire
+    wayland
+    zlib
+  ];
+
+  gpuHelperPath = lib.makeBinPath [
+    coreutils
+    kmod
+    systemd
+  ];
+in
+buildDotnetModule (finalAttrs: {
+  pname = "ghelper";
+  version = "1.0.103";
+
+  src = fetchFromGitHub {
+    owner = "utajum";
+    repo = "g-helper-linux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FD2Z56A6xSjlDGxfvSH4XXLtusOBCtz7MSZdDScayvo=";
+  };
+
+  patches = [
+    # Nix-specific: treat /nix/store installs as Nix-managed on any Linux
+    # distro (resolve Nix-provided helpers from PATH, write stable autostart
+    # entries, disable the privileged self-installer, and check 70-ghelper.rules).
+    ./nix-managed-install.patch
+    # Nix-specific: disable in-app self-updates, beta channel toggle, and
+    # startup update prompts for Nix-managed installations.
+    ./disable-self-update.patch
+    # Nix-specific: drop world-writable compat0666 rules and scope device-node
+    # permissions to seated users (uaccess) and the input group (0660).
+    ./harden-udev-rules.patch
+    # Nix-specific: include Nix-provided tool paths and /run/current-system/sw/bin
+    # in gpu-helper's hardened PATH so execvp finds kmod, systemd, and nvidia-smi.
+    ./fix-gpu-helper-path.patch
+  ];
+
+  projectFile = "src/GHelper.Linux.csproj";
+  testProjectFile = "tests/GHelper.Linux.Tests/GHelper.Linux.Tests.csproj";
+  nugetDeps = ./deps.json;
+
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  # Native AOT self-contained build does not need a separate .NET runtime.
+  dotnet-runtime = null;
+
+  # Upstream csproj pins PublishAot=true and RuntimeIdentifier=linux-x64.
+  runtimeId = "linux-x64";
+  strictDeps = true;
+  __structuredAttrs = true;
+  selfContainedBuild = true;
+  executables = [ "ghelper" ];
+
+  nativeBuildInputs = [
+    addDriverRunpath
+    clang
+    pkg-config
+    udevCheckHook
+  ];
+
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc)
+    fontconfig
+    icu
+    openssl
+    pipewire
+    zlib
+  ];
+
+  runtimeDeps = runtimeLibs;
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${
+      lib.makeBinPath [
+        ryzenadj
+        which
+        wlr-randr
+      ]
+    }:${placeholder "out"}/bin:${placeholder "out"}/libexec"
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      pciutils
+      xdg-utils
+      xrandr
+    ])
+  ];
+
+  postPatch = ''
+    # Remove vendored prebuilt ryzenadj static binary so it is not embedded;
+    # nixpkgs' ryzenadj is provided on PATH instead.
+    rm vendor/ryzenadj/ryzenadj
+
+    substituteInPlace install/90-ghelper.rules \
+      --replace-fail "/bin/chmod" "${lib.getExe' coreutils "chmod"}" \
+      --replace-fail "/bin/sh" "${runtimeShell}" \
+      --replace-fail "VERSION_PLACEHOLDER" "${finalAttrs.version}"
+
+    substituteInPlace install/gpu-block-helper.sh \
+      --replace-fail "#!/bin/bash" "#!${runtimeShell}" \
+      --replace-fail "PATH=/usr/sbin:/usr/bin:/sbin:/bin" \
+        'PATH="${gpuHelperPath}:/run/current-system/sw/bin:/usr/sbin:/usr/bin:/sbin:/bin"' \
+      --replace-fail "/bin/false" "${lib.getExe' coreutils "false"}"
+
+    substituteInPlace install/ghelper-gpu-boot.sh \
+      --replace-fail "#!/usr/bin/env bash" "#!${runtimeShell}" \
+      --replace-fail '/usr/local/lib/ghelper/gpu-helper' '${placeholder "out"}/bin/gpu-helper' \
+      --replace-fail "/bin/false" "${lib.getExe' coreutils "false"}"
+
+    substituteInPlace src/Gpu/GpuBootFiles.cs \
+      --replace-fail "/bin/false" "${lib.getExe' coreutils "false"}"
+
+    # In the Nix sandbox /bin lacks bash and coreutils; keep logger absent while
+    # providing bash + coreutils so test_45_logger_missing still tests missing logger.
+    substituteInPlace install/tests/test-ghelper-gpu-boot.sh \
+      --replace-fail 'PATH="/tmp/nopath:/bin"' \
+        'PATH="/tmp/nopath:${builtins.dirOf runtimeShell}:${lib.makeBinPath [ coreutils ]}"'
+
+    substituteInPlace install/tests/test-gpu-helper.sh \
+      --replace-fail "command -v cc" 'command -v "$CC"' \
+      --replace-fail "cc -O2" '"$CC" -O2'
+  '';
+
+  preBuild = ''
+    # Build PipeWire audio helper (rnnoise + DSP chain); installed to $out/libexec
+    # and resolved via PATH rather than embedded and extracted to ~/.cache.
+    make -C audio-helper CC="$CC" STRIP=true -j"$NIX_BUILD_CORES"
+
+    # Build privileged GPU helper with embedded eBPF filter.
+    # Use unwrapped clang.cc for -target bpf so Nix cc-wrapper host flags
+    # are not injected into BPF compilation.
+    (
+      cd vendor/gpu-helper
+      ${lib.getExe' clang.cc "clang"} -O2 -g -Wall -target bpf -D__TARGET_ARCH_x86 \
+        -c bpf/ghelper_gpublock.bpf.c -o bpf/ghelper_gpublock.bpf.o
+      {
+        printf 'unsigned char gh_bpf_obj[] = {\n'
+        od -An -tx1 -v bpf/ghelper_gpublock.bpf.o \
+          | awk '{for(i=1;i<=NF;i++) printf "0x%s,", $i; print ""}'
+        printf '};\nunsigned int gh_bpf_obj_len = %s;\n' \
+          "$(stat -c%s bpf/ghelper_gpublock.bpf.o)"
+      } > bpf_blob.h
+      "$CC" -O2 -Wall -Wno-unused-result -DNDEBUG -DGH_HAVE_BPF_BLOB \
+        -DGH_NIX_PATH="\"${gpuHelperPath}\"" \
+        -o gpu-helper gpu-helper.c \
+        process_ops.c nvidia_ops.c pci_ops.c wmi_ops.c ec_ops.c msr_ops.c \
+        lenovo_ops.c bpf_ops.c lsm_ops.c \
+        -ldl
+    )
+
+    # Patch gpu-helper RUNPATH before dotnet build embeds it into ghelper.
+    addDriverRunpath vendor/gpu-helper/gpu-helper
+    patchelf --add-rpath ${lib.makeLibraryPath [ libbpf ]} vendor/gpu-helper/gpu-helper
+  '';
+
+  nativeCheckInputs = [
+    util-linux
+  ];
+
+  doCheck = true;
+
+  # Upstream's C# test suite is a standalone console executable (not VSTest).
+  # Run it under a non-PID-1 subshell because the Linux Nix sandbox runs the
+  # builder shell as PID 1, and GpuBlock_AllowedTree_MatchesSelfAndAncestors
+  # inspects its parent process (while IsAllowedTree stops walking at PID 1).
+  checkPhase = ''
+    runHook preCheck
+
+    bash -c '
+      LD_LIBRARY_PATH="$1" ./tests/GHelper.Linux.Tests/bin/Release/net10.0/linux-x64/ghelper-tests
+      rc=$?
+      exit "$rc"
+    ' _ "${lib.makeLibraryPath runtimeLibs}"
+    bash install/tests/test-ghelper-gpu-boot.sh
+    bash install/tests/test-gpu-helper.sh
+
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    rm -f $out/lib/ghelper/ghelper.dbg
+
+    # Place native SkiaSharp/HarfBuzzSharp libraries alongside the binary so
+    # NativeLibExtractor loads them from the exe directory instead of extracting
+    # into ~/.cache.
+    for lib_spec in \
+        "libSkiaSharp.so:skiasharp.nativeassets.linux" \
+        "libHarfBuzzSharp.so:harfbuzzsharp.nativeassets.linux"; do
+      lib_name="''${lib_spec%%:*}"
+      pkg_name="''${lib_spec##*:}"
+      so_path=$(find -L "$NUGET_PACKAGES" "$NUGET_FALLBACK_PACKAGES" \
+                -path "*/$pkg_name/*/runtimes/linux-x64/native/$lib_name" 2>/dev/null \
+                | sort -V | tail -1)
+      if [ -z "$so_path" ]; then
+        echo "ERROR: $lib_name not found in restored NuGet packages" >&2
+        exit 1
+      fi
+      install -m755 "$so_path" "$out/lib/ghelper/$lib_name"
+    done
+
+    install -Dm755 audio-helper/ghelper-audio $out/libexec/ghelper-audio
+    install -Dm755 vendor/gpu-helper/gpu-helper $out/bin/gpu-helper
+    install -Dm755 install/gpu-block-helper.sh $out/bin/gpu-block-helper.sh
+    install -Dm755 install/ghelper-gpu-boot.sh $out/bin/ghelper-gpu-boot.sh
+    # Install before systemd's 73-seat-late.rules so TAG+="uaccess" applies on the same event.
+    install -Dm644 install/90-ghelper.rules $out/lib/udev/rules.d/70-ghelper.rules
+    install -Dm644 install/ghelper.desktop $out/share/applications/ghelper.desktop
+    install -Dm644 install/ghelper.appdata.xml $out/share/metainfo/ghelper.appdata.xml
+    install -Dm644 install/ghelper.png $out/share/icons/hicolor/256x256/apps/ghelper.png
+  '';
+
+  doInstallCheck = true;
+
+  # Re-apply dlopen RUNPATH entries after fixupPhase's shrink-rpath.
+  postFixup = ''
+    addDriverRunpath $out/bin/gpu-helper
+    patchelf --add-rpath ${lib.makeLibraryPath [ libbpf ]} $out/bin/gpu-helper
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.desktop = testers.runCommand {
+      name = "ghelper-desktop-validation";
+      nativeBuildInputs = [ desktop-file-utils ];
+      script = ''
+        desktop-file-validate ${finalAttrs.finalPackage}/share/applications/ghelper.desktop
+        touch "$out"
+      '';
+    };
+  };
+
+  meta = {
+    description = "ASUS/Lenovo laptop control utility for Linux";
+    homepage = "https://github.com/utajum/g-helper-linux";
+    changelog = "https://github.com/utajum/g-helper-linux/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    maintainers = with lib.maintainers; [ yeetologist ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "ghelper";
+  };
+})
