From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.26.0 -> 1.0.39.1
Date: Mon, 30 Jan 2017 18:23:22 +0000
Message-ID: <22284.c276146128@nixpkgs.nixlore.dev>
In-Reply-To: <22284@nixpkgs.nixlore.dev>
References: <22284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22284#issuecomment-276146128
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood Yep, I believe now that patch is still useful -- what I propose is to use `EXTRASYSCONFDIR` instead of using environment variables _in addition_ to the patch, to omit need of environment variables on NixOS.

It should still be portable because `EXTRASYSCONFDIR` by default points to `/etc` giving `/etc/vulkan/icd.d` while _de facto_ standard is `/usr/share/vulkan/icd.d`. We could also make it better by patching loader instead to look in `driverLink` _in addition_ to `EXTRASYSCONFDIR` (I was too lazy to do this but should be very simple).

EDIT: To clarify -- `vulkan-loader` uses not only `EXTRASYSCONFDIR` but also several other paths including `/usr/share/vulkan/icd.d`.
