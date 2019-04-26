From: "kionka" <kionka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel oops with 4.19.36 at boot
Date: Fri, 26 Apr 2019 02:46:10 +0000
Message-ID: <60126.c486906035@nixpkgs.nixlore.dev>
In-Reply-To: <60126@nixpkgs.nixlore.dev>
References: <60126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60126#issuecomment-486906035
X-GitHub-Login: kionka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also hit this on my Dell XPS. I'm surprised more people haven't experienced this. This was a nightmare to fix since when I tried to use an earlier build, the wifi refused to connect. I ended up looking through the issues. It's surprisingly hard to get this working without a mouse, so I just want to document more explicitly how to fix this.

I tried using the nixos-unstable and the 19.03 channel, but it must not have made it in yet.

Add this to your `/etc/nixos/configuration.nix`:

```
  boot.kernelPatches = [
    {
      name = "i2c-oops";
      patch = ./i2c-oops.patch;
    }
  ];
```

And put this file in `/etc/nixos/i2c-oops.patch`:

```
diff --git a/drivers/hid/i2c-hid/i2c-hid-dmi-quirks.c b/drivers/hid/i2c-hid/i2c-hid-dmi-quirks.c
index 1d645c9ab417bf..cac262a912c124 100644
--- a/drivers/hid/i2c-hid/i2c-hid-dmi-quirks.c
+++ b/drivers/hid/i2c-hid/i2c-hid-dmi-quirks.c
@@ -337,7 +337,8 @@ static const struct dmi_system_id i2c_hid_dmi_desc_override_table[] = {
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "FlexBook edge11 - M-FBE11"),
 		},
 		.driver_data = (void *)&sipodev_desc
-	}
+	},
+	{ }	/* Terminate list */
 };
 
 
```

Or you can download it from here: https://raw.githubusercontent.com/ambrop72/nixpkgs/4474b90989643d84be2812da5e308c2d97bf74e6/pkgs/os-specific/linux/kernel/i2c-oops.patch

Which comes from this PR as mentioned above: https://github.com/NixOS/nixpkgs/pull/60172
