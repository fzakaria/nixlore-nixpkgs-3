From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system regularly freezing
Date: Tue, 13 Aug 2019 22:48:26 +0000
Message-ID: <61851.c521037687@nixpkgs.nixlore.dev>
In-Reply-To: <61851@nixpkgs.nixlore.dev>
References: <61851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61851#issuecomment-521037687
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, I found a difference between the `dmesg` of when it does/does-not find the battery:

```diff
--- bad.txt  2019-08-13 15:45:34.675488636 -0700
+++ good.txt  2019-08-13 15:45:47.618065682 -0700
@@ -0,0 +1 @@
+ACPI: Smart Battery System [SBS0]: Battery Slot [BAT0] (battery present)
```

The rest of the ACPI is exactly the same, but at least I know I'm not crazy.
