From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darktable: Does not find OpenCL libraries
Date: Sat, 23 Jun 2018 12:24:18 +0000
Message-ID: <42429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42429
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Darktable can make use of OpenCL, but the nix package apparently isn't set up properly to allow this.

### Steps to reproduce

Run `darktable-cltest`:

```
0.029692 [opencl_init] opencl related configuration options:
0.029703 [opencl_init]
0.029708 [opencl_init] opencl: 1
0.029712 [opencl_init] opencl_library: ''
0.029716 [opencl_init] opencl_memory_requirement: 768
0.029720 [opencl_init] opencl_memory_headroom: 300
0.029723 [opencl_init] opencl_device_priority: '*/!0,*/*/*'
0.029727 [opencl_init] opencl_mandatory_timeout: 200
0.029731 [opencl_init] opencl_size_roundup: 16
0.029734 [opencl_init] opencl_async_pixelpipe: 0
0.029737 [opencl_init] opencl_synch_cache: 0
0.029741 [opencl_init] opencl_number_event_handles: 25
0.029744 [opencl_init] opencl_micro_nap: 1000
0.029747 [opencl_init] opencl_use_pinned_memory: 0
0.029752 [opencl_init] opencl_use_cpu_devices: 0
0.029754 [opencl_init] opencl_avoid_atomics: 0
0.029755 [opencl_init]
0.029853 [opencl_init] could not find opencl runtime library 'libOpenCL'
0.029883 [opencl_init] could not find opencl runtime library 'libOpenCL.so'
0.029906 [opencl_init] could not find opencl runtime library 'libOpenCL.so.1'
0.029909 [opencl_init] no working opencl library found. Continue with opencl disabled
0.029911 [opencl_init] FINALLY: opencl is NOT AVAILABLE on this system.
0.029913 [opencl_init] initial status of opencl enabled flag is OFF.
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.09pre143771.a8c71037e04 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre143771.a8c71037e04"`
 - channels(lukas): `"stable-17.03.1949.78e9665b48f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

OpenCL is set up properly on my system:

```
% nix-shell -p opencl-info --run "opencl-info"
Number of platforms: 1
CL_PLATFORM_PROFILE: FULL_PROFILE
CL_PLATFORM_VERSION: OpenCL 2.0 LINUX
CL_PLATFORM_NAME: Intel(R) OpenCL
CL_PLATFORM_VENDOR: Intel(R) Corporation
CL_PLATFORM_EXTENSIONS: cl_khr_icd cl_khr_global_int32_base_atomics cl_khr_global_int32_extended_atomics cl_khr_local_int32_base_atomics cl_khr_local_int32_extended_atomics cl_khr_byte_addres
sable_store cl_khr_depth_images cl_khr_3d_image_writes cl_intel_exec_by_local_thread cl_khr_spir cl_khr_fp64 cl_khr_image2d_from_buffer
Number of devices: 1
CL_DEVICE_TYPE: CL_DEVICE_TYPE_CPU
CL_DEVICE_VENDOR_ID: 32902
CL_DEVICE_MAX_COMPUTE_UNITS: 4
CL_DEVICE_MAX_WORK_ITEM_DIMENSIONS: 3
CL_DEVICE_MAX_WORK_ITEM_SIZES: 8192 8192 8192
CL_DEVICE_MAX_WORK_GROUP_SIZE: 8192
CL_DEVICE_PREFERRED_VECTOR_WIDTH_CHAR: 1
CL_DEVICE_PREFERRED_VECTOR_WIDTH_SHORT: 1
CL_DEVICE_PREFERRED_VECTOR_WIDTH_INT: 1
CL_DEVICE_PREFERRED_VECTOR_WIDTH_LONG: 1
CL_DEVICE_PREFERRED_VECTOR_WIDTH_FLOAT: 1
CL_DEVICE_PREFERRED_VECTOR_WIDTH_DOUBLE: 1
CL_DEVICE_PREFERRED_VECTOR_WIDTH_HALF: 0
CL_DEVICE_NATIVE_VECTOR_WIDTH_CHAR: 32
CL_DEVICE_NATIVE_VECTOR_WIDTH_SHORT: 16
CL_DEVICE_NATIVE_VECTOR_WIDTH_INT: 8
CL_DEVICE_NATIVE_VECTOR_WIDTH_LONG: 4
CL_DEVICE_NATIVE_VECTOR_WIDTH_FLOAT: 8
CL_DEVICE_NATIVE_VECTOR_WIDTH_DOUBLE: 4
CL_DEVICE_NATIVE_VECTOR_WIDTH_HALF: 0
CL_DEVICE_MAX_CLOCK_FREQUENCY: 2400
CL_DEVICE_ADDRESS_BITS: 64
CL_DEVICE_MAX_MEM_ALLOC_SIZE: 4177634304
CL_DEVICE_IMAGE_SUPPORT: true
CL_DEVICE_MAX_READ_IMAGE_ARGS: 480
CL_DEVICE_MAX_WRITE_IMAGE_ARGS: 480
CL_DEVICE_IMAGE2D_MAX_WIDTH: 16384
CL_DEVICE_IMAGE2D_MAX_HEIGHT: 16384
CL_DEVICE_IMAGE3D_MAX_WIDTH: 2048
CL_DEVICE_IMAGE3D_MAX_HEIGHT: 2048
CL_DEVICE_IMAGE3D_MAX_DEPTH: 2048
CL_DEVICE_MAX_SAMPLERS: 480
CL_DEVICE_MAX_PARAMETER_SIZE: 3840
CL_DEVICE_MEM_BASE_ADDR_ALIGN: 1024
CL_DEVICE_SINGLE_FP_CONFIG: CL_FP_DENORM CL_FP_INF_NAN CL_FP_ROUND_TO_NEAREST
CL_DEVICE_DOUBLE_FP_CONFIG: CL_FP_DENORM CL_FP_INF_NAN CL_FP_ROUND_TO_NEAREST CL_FP_ROUND_TO_ZERO CL_FP_ROUND_TO_INF CL_FP_FMA
CL_DEVICE_GLOBAL_MEM_CACHE_TYPE: CL_READ_WRITE_CACHE
CL_DEVICE_GLOBAL_MEM_CACHELINE_SIZE: 64
CL_DEVICE_GLOBAL_MEM_CACHE_SIZE: 262144
CL_DEVICE_GLOBAL_MEM_SIZE: 16710537216
CL_DEVICE_MAX_CONSTANT_BUFFER_SIZE: 131072
CL_DEVICE_MAX_CONSTANT_ARGS: 480
CL_DEVICE_LOCAL_MEM_TYPE: CL_GLOBAL
CL_DEVICE_LOCAL_MEM_SIZE: 32768
CL_DEVICE_ERROR_CORRECTION_SUPPORT: false
CL_DEVICE_HOST_UNIFIED_MEMORY: true
CL_DEVICE_PROFILING_TIMER_RESOLUTION: 1
CL_DEVICE_ENDIAN_LITTLE: true
CL_DEVICE_AVAILABLE: true
CL_DEVICE_COMPILER_AVAILABLE: true
CL_DEVICE_EXECUTION_CAPABILITIES: CL_EXEC_KERNEL CL_EXEC_NATIVE_KERNEL
CL_DEVICE_QUEUE_PROPERTIES: CL_QUEUE_OUT_OF_ORDER_EXEC_MODE_ENABLE CL_QUEUE_PROFILING_ENABLE
CL_DEVICE_PLATFORM: 0xfa38c0
CL_DEVICE_NAME: Intel(R) Core(TM) i7-7560U CPU @ 2.40GHz
CL_DEVICE_VENDOR: Intel(R) Corporation
CL_DRIVER_VERSION: 1.2.0.475
CL_DEVICE_PROFILE: FULL_PROFILE
CL_DEVICE_VERSION: OpenCL 2.0 (Build 475)
CL_DEVICE_OPENCL_C_VERSION: OpenCL C 2.0
CL_DEVICE_EXTENSIONS: cl_khr_icd cl_khr_global_int32_base_atomics cl_khr_global_int32_extended_atomics cl_khr_local_int32_base_atomics cl_khr_local_int32_extended_atomics cl_khr_byte_addressable_store cl_khr_depth_images cl_khr_3d_image_writes cl_intel_exec_by_local_thread cl_khr_spir cl_khr_fp64 cl_khr_image2d_from_buffer
```

cc darktable maintainers: @cillianderoiste  @rickynils  @flosse @mrVanDalo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42429
