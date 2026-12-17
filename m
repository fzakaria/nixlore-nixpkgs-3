From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamwebhelper crashloops due to reading /run/current-system/sw/lib/libbeidpkcs11.so from ~/.pki/nssdb/pkcs11.txt on NixOS 24.05.20240323.44d0940 (Uakari) x86_64
Date: Thu, 17 Dec 2026 23:18:12 +0000
Message-ID: <298662.c7824294801@nixpkgs.nixlore.dev>
In-Reply-To: <298662@nixpkgs.nixlore.dev>
References: <298662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298662#issuecomment-7824294801
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217231812.KBk9itEQ4mjOWjoOlbjyXZ-kr9y9Lo1psnV5AT53unA@z>

Proposed patch for eid-mw , written by SubQ Savant 1.4 Free in opencode2:

Verified, not just written:
- Generated as a real unified diff from the eID v5.2.2 source after applying all changes programmatically (every replacement asserted to match exactly once).
- patch -p1 --dry-run succeeds against v5.2.2 (the version nixpkgs ships today).
- patch -p1 --dry-run also succeeds against v6.0.0 (the newest upstream tag), with only line-number offsets.
Hunks:
Hunk	What it fixes
@@ -69	CConfig::Init: never throws; corrected inverted getpwuid_r check
@@ -178	GetStringInt(location): returns L"" instead of throwing EIDMW_CONF
@@ -187	GetStringInt(name, section): plain USER→SYSTEM fallback, no try/catch
@@ -230, @@ -263	GetString: default-fallback without exceptions
@@ -290 … @@ -344	GetLong overloads: LONG_MIN means "not found", no throw
@@ -472	eidmw_config_get_log_level: fixed inverted wstring::compare logic
Apply with:
patch -p1 < /tmp/configuration.cpp.patch   # from the eid-mw source root
Not done: compiling the patched module or re-running the Steam experiment against the patched build - the patch is verified to apply, not yet verified at runtime. That is the next step if you want it.
Build · SubQ Savant 1.4 Free · 2m 18s · 88.8 tok/s

[configuration.cpp.patch](https://github.com/user-attachments/files/36522970/configuration.cpp.patch)
