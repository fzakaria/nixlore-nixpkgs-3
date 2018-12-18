From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu driver failed to initialize
Date: Tue, 18 Dec 2018 17:27:52 +0000
Message-ID: <52430.c448302159@nixpkgs.nixlore.dev>
In-Reply-To: <52430@nixpkgs.nixlore.dev>
References: <52430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52430#issuecomment-448302159
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have run into this too on 4.14.88.
X failed to start and logs show
```
Dec 18 10:46:48 fangorn kernel: amdgpu 0000:01:00.0: Direct firmware load for amdgpu/polaris11_k_mc.bin failed with error -2
Dec 18 10:46:48 fangorn kernel: mc: Failed to load firmware "amdgpu/polaris11_k_mc.bin"
Dec 18 10:46:48 fangorn kernel: [drm:gmc_v8_0_sw_init [amdgpu]] *ERROR* Failed to load mc firmware!
Dec 18 10:46:48 fangorn kernel: [drm:amdgpu_device_init [amdgpu]] *ERROR* sw_init of IP block <gmc_v8_0> failed -2
Dec 18 10:46:48 fangorn kernel: amdgpu 0000:01:00.0: amdgpu_init failed
Dec 18 10:46:48 fangorn kernel: amdgpu 0000:01:00.0: Fatal error during GPU init
Dec 18 10:46:48 fangorn kernel: [drm] amdgpu: finishing device.
Dec 18 10:46:48 fangorn kernel: [TTM] Memory type 2 has not been initialized
Dec 18 10:46:48 fangorn kernel: amdgpu: probe of 0000:01:00.0 failed with error -2
```
