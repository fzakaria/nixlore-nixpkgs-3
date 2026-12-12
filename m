From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] home-assistant: fix tests with pyotp 2.12
Date: Sat, 12 Dec 2026 15:20:00 +0000
Message-ID: <601400.patch.59a3ff64f763@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/59a3ff64f7638d8f0e4bb1151ecbd26f115e4047
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152000.qzppvkUwsaRj_rPvae-iTtm7_FiLiUT27dGm-B9GhNw@z>

---
 pkgs/servers/home-assistant/default.nix       |  4 +
 .../home-assistant/patches/pyotp-2.12.patch   | 86 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/patches/pyotp-2.12.patch

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 7226d2627fcc..4d74f5105d89 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -211,6 +211,10 @@ python3Packages.buildPythonApplication rec {
     (replaceVars ./patches/coreutils-path.patch {
       echo = lib.getExe' coreutils "echo";
     })
+
+    # Fix compatibility with pyotp 2.12
+    # Upstream PR: https://github.com/home-assistant/core/pull/198171
+    ./patches/pyotp-2.12.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/servers/home-assistant/patches/pyotp-2.12.patch b/pkgs/servers/home-assistant/patches/pyotp-2.12.patch
new file mode 100644
index 000000000000..44726d49d001
--- /dev/null
+++ b/pkgs/servers/home-assistant/patches/pyotp-2.12.patch
@@ -0,0 +1,86 @@
+diff --git a/homeassistant/auth/mfa_modules/notify.py b/homeassistant/auth/mfa_modules/notify.py
+index e608f46f11fd87..4fe42068e2fe85 100644
+--- a/homeassistant/auth/mfa_modules/notify.py
++++ b/homeassistant/auth/mfa_modules/notify.py
+@@ -24,7 +24,7 @@
+     SetupFlow,
+ )
+ 
+-REQUIREMENTS = ["pyotp==2.10.0"]
++REQUIREMENTS = ["pyotp==2.12.5"]
+ 
+ CONF_MESSAGE = "message"
+ 
+@@ -78,7 +78,7 @@ def _verify_otp(secret: str, otp: str, count: int) -> bool:
+     """Verify one time password."""
+     import pyotp  # noqa: PLC0415
+ 
+-    return bool(pyotp.HOTP(secret).verify(otp, count))
++    return bool(pyotp.HOTP(secret).verify(otp, counter=count))
+ 
+ 
+ @attr.s(slots=True)
+diff --git a/homeassistant/auth/mfa_modules/totp.py b/homeassistant/auth/mfa_modules/totp.py
+index e9335868e0abe1..c2b29243a70782 100644
+--- a/homeassistant/auth/mfa_modules/totp.py
++++ b/homeassistant/auth/mfa_modules/totp.py
+@@ -18,7 +18,7 @@
+     SetupFlow,
+ )
+ 
+-REQUIREMENTS = ["pyotp==2.10.0", "PyQRCode==1.2.1"]
++REQUIREMENTS = ["pyotp==2.12.5", "PyQRCode==1.2.1"]
+ 
+ CONFIG_SCHEMA = MULTI_FACTOR_AUTH_MODULE_SCHEMA.extend({}, extra=probatio.PREVENT_EXTRA)
+ 
+diff --git a/homeassistant/components/otp/config_flow.py b/homeassistant/components/otp/config_flow.py
+index 37d895c6df2cb2..328c825ef9761f 100644
+--- a/homeassistant/components/otp/config_flow.py
++++ b/homeassistant/components/otp/config_flow.py
+@@ -1,6 +1,7 @@
+ """Config flow for One-Time Password (OTP) integration."""
+ 
+ import binascii
++from functools import partial
+ import logging
+ from re import sub
+ from typing import Any, override
+@@ -105,9 +106,11 @@ async def async_step_confirm(
+             errors["base"] = "invalid_code"
+ 
+         provisioning_uri = await self.hass.async_add_executor_job(
+-            pyotp.TOTP(self.user_input[CONF_TOKEN]).provisioning_uri,
+-            self.user_input[CONF_NAME],
+-            "Home Assistant",
++            partial(
++                pyotp.TOTP(self.user_input[CONF_TOKEN]).provisioning_uri,
++                self.user_input[CONF_NAME],
++                issuer_name="Home Assistant",
++            )
+         )
+         data_schema = STEP_CONFIRM_DATA_SCHEMA.extend(
+             {
+diff --git a/homeassistant/components/otp/manifest.json b/homeassistant/components/otp/manifest.json
+index d8e953bfe19b44..5484a96207ae1f 100644
+--- a/homeassistant/components/otp/manifest.json
++++ b/homeassistant/components/otp/manifest.json
+@@ -9,5 +9,5 @@
+   "iot_class": "local_polling",
+   "loggers": ["pyotp"],
+   "quality_scale": "internal",
+-  "requirements": ["pyotp==2.10.0"]
++  "requirements": ["pyotp==2.12.5"]
+ }
+diff --git a/requirements_all.txt b/requirements_all.txt
+index 1ef86c3a5d8718..b5c34d05d4eaff 100644
+--- a/requirements_all.txt
++++ b/requirements_all.txt
+@@ -2594,7 +2594,7 @@ pyotgw==2.3.0
+ # homeassistant.auth.mfa_modules.notify
+ # homeassistant.auth.mfa_modules.totp
+ # homeassistant.components.otp
+-pyotp==2.10.0
++pyotp==2.12.5
+ 
+ # homeassistant.components.overkiz
+ pyoverkiz[nexity]==2.3.4
