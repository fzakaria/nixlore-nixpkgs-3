From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftshader: init at 2020-03-31
Date: Thu, 02 Apr 2020 22:08:55 +0000
Message-ID: <83874.c608116972@nixpkgs.nixlore.dev>
In-Reply-To: <83874@nixpkgs.nixlore.dev>
References: <83874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83874#issuecomment-608116972
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `vulkaninfo` against this ICD results in a weird crash:
```
VK_ICD_FILENAMES=/nix/store/fxnhndsv0accg8z0sy6mii0zzjab6dv1-swiftshader-2020-03-31/share/vulkan/icd.d/vk_swiftshader_icd.json /nix/store/7bppi7hhkhn1c7jsip2a33kmdr9kc0kj-vulkan-tools-1.2.131.1/bin/vulkaninfo
<snip>
GPU id : 0 (SwiftShader Device (LLVM 7.0.1)):
	Surface types: count = 1
		VK_KHR_xlib_surface
	Formats: count = 2
		SurfaceFormat[0]:
			format = FORMAT_B8G8R8A8_UNORM
			colorSpace = COLOR_SPACE_SRGB_NONLINEAR_KHR
		SurfaceFormat[1]:
			format = FORMAT_B8G8R8A8_SRGB
			colorSpace = COLOR_SPACE_SRGB_NONLINEAR_KHR
	Present Modes: count = 2
		PRESENT_MODE_FIFO_KHR
		PRESENT_MODE_MAILBOX_KHR
	VkSurfaceCapabilitiesKHR:
	-------------------------
		minImageCount       = 1
		maxImageCount       = 0
		currentExtent:
			width  = 256
			height = 256
		minImageExtent:
			width  = 256
			height = 256
		maxImageExtent:
			width  = 256
			height = 256
		maxImageArrayLayers = 1
		supportedTransforms:
			SURFACE_TRANSFORM_IDENTITY_BIT_KHR
		currentTransform:
			SURFACE_TRANSFORM_IDENTITY_BIT_KHR
		supportedCompositeAlpha:
			COMPOSITE_ALPHA_OPAQUE_BIT_KHR
		supportedUsageFlags:
			IMAGE_USAGE_TRANSFER_SRC_BIT
			IMAGE_USAGE_TRANSFER_DST_BIT
			IMAGE_USAGE_SAMPLED_BIT
			IMAGE_USAGE_COLOR_ATTACHMENT_BIT
	VkSurfaceCapabilities2EXT:
	--------------------------
		supportedSurfaceCounters:
zsh: segmentation fault  VK_ICD_FILENAMES= 
```
Running in gdb produces instead:
```
/build/SwiftShader-5cf1e9a/src/Vulkan/libVulkan.cpp:2937 vkGetPhysicalDeviceProperties2 TRACE_ASSERT: pProperties->pNext sType = 1000148001
Program received signal SIGABRT, Aborted.
0x00007ffff78ec15a in raise () from /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libc.so.6
(gdb) bt
#0  0x00007ffff78ec15a in raise () from /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libc.so.6
#1  0x00007ffff78d6548 in abort () from /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libc.so.6
#2  0x00007ffff691e0d2 in ?? () from /nix/store/fxnhndsv0accg8z0sy6mii0zzjab6dv1-swiftshader-2020-03-31/lib/libvk_swiftshader.so
#3  0x00007ffff693728b in vkGetPhysicalDeviceProperties2 () from /nix/store/fxnhndsv0accg8z0sy6mii0zzjab6dv1-swiftshader-2020-03-31/lib/libvk_swiftshader.so
#4  0x0000000000457f45 in AppGpu::AppGpu(AppInstance&, unsigned int, VkPhysicalDevice_T*, pNextChainInfos) ()
#5  0x000000000040f067 in main ()

```
