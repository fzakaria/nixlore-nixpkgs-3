From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Started udev Wait for Complete Device Initialization (NixOS 17.03)
Date: Tue, 14 Mar 2017 09:10:34 +0000
Message-ID: <23729.c286362521@nixpkgs.nixlore.dev>
In-Reply-To: <23729@nixpkgs.nixlore.dev>
References: <23729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23729#issuecomment-286362521
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like either an ACPI bug that was previously masked by something or a kernel regression. Possible steps:

1. Search your laptop model across the kernel bug tracker;
2. Update BIOS (often helps but check if you can rollback, just in case);
3. Try various `acpi_osi=` options. Warning, this can break other things in subtle ways (for example you may get rid of errors but backlight buttons stop working).
