From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages_13_5: 13.5.0 -> 13.5.1
Date: Thu, 10 Dec 2026 09:34:15 +0000
Message-ID: <600253.patch.dc923c0ce70e@nixpkgs.nixlore.dev>
In-Reply-To: <600253@nixpkgs.nixlore.dev>
References: <600253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600253/commits/dc923c0ce70e0aadca5c1a0a15fcc59dd5bb0d7c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUDA 13.5 Update 1 ships cuBLAS 13.11.0.59, newer than the standalone
13.10.1 release, so drop the cuBLAS pin and its now unused manifest.

Changelog:
https://docs.nvidia.com/cuda/archive/13.5.1/cuda-toolkit-release-notes/index.html

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../manifests/cublas/redistrib_13.10.1.json   |   30 -
 .../manifests/cuda/redistrib_13.5.0.json      | 1053 ----------------
 .../manifests/cuda/redistrib_13.5.1.json      | 1055 +++++++++++++++++
 pkgs/top-level/cuda-packages.nix              |    7 +-
 4 files changed, 1058 insertions(+), 1087 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.10.1.json
 delete mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.5.0.json
 create mode 100644 pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.5.1.json

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.10.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.10.1.json
deleted file mode 100644
index e0d996ad02da..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cublas/redistrib_13.10.1.json
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-    "release_date": "2026-11-17",
-    "release_label": "13.10.1",
-    "release_product": "cublas",
-    "libcublas": {
-        "name": "CUDA cuBLAS",
-        "license": "cuBLAS library",
-        "license_path": "libcublas/LICENSE.txt",
-        "version": "13.10.1.6",
-        "linux-x86_64": {
-            "cuda13": {
-                "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-13.10.1.6_cuda13-archive.tar.xz",
-                "sha256": "2352f4b5e8dee115bed44d398dc7761d9ca3273cf37587cc8753782f1219906c",
-                "md5": "009c6bbd2551e9b5eec297d53b90484d",
-                "size": "888339428"
-            }
-        },
-        "cuda_variant": [
-            "13"
-        ],
-        "linux-sbsa": {
-            "cuda13": {
-                "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-13.10.1.6_cuda13-archive.tar.xz",
-                "sha256": "98d9a471d5dc25b3da1ccc308d909359c6b1ee7783386a6a20cd30af97744ea8",
-                "md5": "60c9dc4821b8190772b9ab5db6429852",
-                "size": "1114456244"
-            }
-        }
-    }
-}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.5.0.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.5.0.json
deleted file mode 100644
index f1ae5e8b8458..000000000000
--- a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.5.0.json
+++ /dev/null
@@ -1,1053 +0,0 @@
-{
-    "release_date": "2026-11-04",
-    "release_label": "13.5.0",
-    "release_product": "cuda",
-    "cccl": {
-        "name": "CXX Core Compute Libraries",
-        "license": "CCCL EULA",
-        "license_path": "cccl/LICENSE.txt",
-        "version": "13.3.5.0.6",
-        "linux-x86_64": {
-            "relative_path": "cccl/linux-x86_64/cccl-linux-x86_64-13.3.5.0.6-archive.tar.xz",
-            "sha256": "5139f641e72df6b0c64ee9e68cabaeafa9a5e36a4b1f7d370a1dc0dac62dd72f",
-            "md5": "c3466aa1710deb7ee0ef8f2abf15123e",
-            "size": "1486800"
-        },
-        "linux-sbsa": {
-            "relative_path": "cccl/linux-sbsa/cccl-linux-sbsa-13.3.5.0.6-archive.tar.xz",
-            "sha256": "c308969d8ad6de704c3f8be9ccf5ff2c9b40dd6e23b43b6e4057d255779d5ada",
-            "md5": "8ded656840c6cd9e0427d2365ff6d917",
-            "size": "1486484"
-        },
-        "windows-x86_64": {
-            "relative_path": "cccl/windows-x86_64/cccl-windows-x86_64-13.3.5.0.6-archive.zip",
-            "sha256": "33b31a28db58aff9bd0a60a53e8424086b65da0684dade8f3c81ff2ff6f6a563",
-            "md5": "5a138f284961222609ab7d6cc57c8a64",
-            "size": "4220625"
-        },
-        "windows-arm64": {
-            "relative_path": "cccl/windows-arm64/cccl-windows-arm64-13.3.5.0.6-archive.zip",
-            "sha256": "b640d71365ed2f0c70de918f41ded5e84474f773cefeff094f395c5d1e5a7a53",
-            "md5": "e54d01731bf806dbb3f3e6e02ef30038",
-            "size": "4154100"
-        }
-    },
-    "cuda_compat_orin": {
-        "name": "CUDA compat orin L4T",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_compat_orin/LICENSE.txt",
-        "version": "13.5.47659993",
-        "linux-sbsa": {
-            "relative_path": "cuda_compat_orin/linux-sbsa/cuda_compat_orin-linux-sbsa-13.5.47659993-archive.tar.xz",
-            "sha256": "a2b18e87e6a1fd57d5b284bcd307f80d4466541b66e7f047b5a333ab682aa76c",
-            "md5": "f256fc3fd044c15dc8fb9c864c1977c1",
-            "size": "91572800"
-        }
-    },
-    "cuda_crt": {
-        "name": "CUDA CRT",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_crt/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "cuda_crt/linux-x86_64/cuda_crt-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "0df5c0ca27392152f370751c82b27ff1ab67661e4810cfc7248e2e03479c9ae0",
-            "md5": "23015180b188ca65b68301de148b4b1a",
-            "size": "109348"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_crt/linux-sbsa/cuda_crt-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "65d373eead42f1544363027c9ee3e6e6eb223c27743749e84ce1e9595bc71b33",
-            "md5": "49f191f381ff1f489d625e30e9727c8a",
-            "size": "109440"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_crt/windows-x86_64/cuda_crt-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "acf9730a9731f08fab5719684ed3e64f16cb592571c700bfa342fe32d3ca2047",
-            "md5": "721136200e89d3a3a4cdc83f85e0c6e2",
-            "size": "176318"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_crt/windows-arm64/cuda_crt-windows-arm64-13.5.37-archive.zip",
-            "sha256": "d473996aed38f077a59fdf3bae637da5f424dc41dc3db26a7eedf3f5710d2144",
-            "md5": "c8e16317835efedaa35c87806a82f145",
-            "size": "177719"
-        }
-    },
-    "cuda_ctadvisor": {
-        "name": "ctadvisor",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_ctadvisor/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "cuda_ctadvisor/linux-x86_64/cuda_ctadvisor-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "20540c238df480989e83d2d383028903bc8e46bd61114298e0be0d8112166bf9",
-            "md5": "8ebba927463af7638dcac57d72471ee0",
-            "size": "848220"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_ctadvisor/linux-sbsa/cuda_ctadvisor-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "94edfc213d8fd4e3daac64d31de3e326adf02b9cab5513a17e8a9e4239f41cc6",
-            "md5": "9753df6475ce4280a6178da1487619b5",
-            "size": "731520"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_ctadvisor/windows-x86_64/cuda_ctadvisor-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "f730a85cf6d844dc596adb20a54c1eeb00279d6b75d67bcd75a1bc614113c23f",
-            "md5": "6e5b3498b4f466cd40334aa0354141ad",
-            "size": "867634"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_ctadvisor/windows-arm64/cuda_ctadvisor-windows-arm64-13.5.37-archive.zip",
-            "sha256": "47e46b7e3b1cff7180c2c97741d0db66b7236e73a2c8398aeb19139f8f275140",
-            "md5": "241145ea7003dfb57c92a284f88ef088",
-            "size": "745910"
-        }
-    },
-    "cuda_cudart": {
-        "name": "CUDA Runtime (cudart)",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_cudart/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "cuda_cudart/linux-x86_64/cuda_cudart-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "26ca1b8963ce1b73e0e77113c711730545cacaaee7233c0526477d96d4c621fe",
-            "md5": "c7c180a3f76666fc3511a0cbb0929a43",
-            "size": "1694180"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_cudart/linux-sbsa/cuda_cudart-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "9da80d6aa87f5bc46971c1343024f30a850aca9aac03da95219880aaf854154f",
-            "md5": "1e02b493b3c8da7208624d92b3475a9b",
-            "size": "1701040"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_cudart/windows-x86_64/cuda_cudart-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "ef9747b13bd2c2c199a5f2756b56c94d0b5acf04556ce95ef4649122ee9b752a",
-            "md5": "f7bb0f41dbf78b124e1d45f3088e70ad",
-            "size": "2742330"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_cudart/windows-arm64/cuda_cudart-windows-arm64-13.5.37-archive.zip",
-            "sha256": "2327bb5c60b24dfdfec4ab12504afc32d93eb22b35c116d1ba8a6f63648e2376",
-            "md5": "4caabb5ee983352fa01d4aab452a2538",
-            "size": "2781725"
-        }
-    },
-    "cuda_culibos": {
-        "name": "CUDA MATH Library (cuda culibos)",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_culibos/LICENSE.txt",
-        "version": "13.5.25",
-        "linux-x86_64": {
-            "relative_path": "cuda_culibos/linux-x86_64/cuda_culibos-linux-x86_64-13.5.25-archive.tar.xz",
-            "sha256": "4c03a0e737f474923823687c93b43a0727e424dcbc53eb44fb116995c87df713",
-            "md5": "3510f6c1799aa210733bc52b4c48b5dd",
-            "size": "21468"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_culibos/linux-sbsa/cuda_culibos-linux-sbsa-13.5.25-archive.tar.xz",
-            "sha256": "78d7ce9b78d69196b85fd1bfae591d7c1537393242c3a39e616ca8dfade68a99",
-            "md5": "fd5616a38bc64aede4a76b596c625f3b",
-            "size": "21508"
-        }
-    },
-    "cuda_cuobjdump": {
-        "name": "CUDA cuobjdump",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_cuobjdump/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "cuda_cuobjdump/linux-x86_64/cuda_cuobjdump-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "cef2d02c05b3f6300ac8972ddb960feb899e614575476bf45dbbdf70c330d2ae",
-            "md5": "f0da8c469dcb3d44d9fa580fd0b927f2",
-            "size": "245392"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_cuobjdump/linux-sbsa/cuda_cuobjdump-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "e5483cdd90f605ca2a135a91a1cb56d4b7144cf88925db10ae9b6ef12a7cef21",
-            "md5": "297aecf69e889fed77abd0402954766a",
-            "size": "273140"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_cuobjdump/windows-x86_64/cuda_cuobjdump-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "a1e4fed1a7499778ae2f856e63cc6252baac4d4f7f875cb358bcb776f3274240",
-            "md5": "e44dd4e23bf41613a32d02c0d25ccbb3",
-            "size": "6668274"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_cuobjdump/windows-arm64/cuda_cuobjdump-windows-arm64-13.5.37-archive.zip",
-            "sha256": "d2630f568051ebb8bef83d21866a44b238615c2489b86db08cde6f95e3f1dd8f",
-            "md5": "1a7f6bf24164514b896fae235f9874d2",
-            "size": "6326503"
-        }
-    },
-    "cuda_cupti": {
-        "name": "NVIDIA profiling tools runtime library",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_cupti/LICENSE.txt",
-        "version": "13.5.25",
-        "linux-x86_64": {
-            "relative_path": "cuda_cupti/linux-x86_64/cuda_cupti-linux-x86_64-13.5.25-archive.tar.xz",
-            "sha256": "a2a197edf12ec2761314eaaca85f927f6b0f42f709bfbce6203b992edf9f8d0a",
-            "md5": "777b1f3cad88d5d4592b3a6c462d4b89",
-            "size": "20153080"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_cupti/linux-sbsa/cuda_cupti-linux-sbsa-13.5.25-archive.tar.xz",
-            "sha256": "a2af4d1b864a80969e1f589b27491617c701584684e2f7a478be0ca719ec04f6",
-            "md5": "918f572c9aaf11f02c944018a122723a",
-            "size": "14701560"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_cupti/windows-x86_64/cuda_cupti-windows-x86_64-13.5.25-archive.zip",
-            "sha256": "afee8b3a13d6d009a042e3b9addef0675c433199fd299e78db1cdd5aaf5b8c62",
-            "md5": "863588d9596cae52e7a3011067ad8c15",
-            "size": "17795172"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_cupti/windows-arm64/cuda_cupti-windows-arm64-13.5.25-archive.zip",
-            "sha256": "cc0981c6f22839c20e2edfccb58eee39c792c0f6c84178f3a2be1b2853ad2c18",
-            "md5": "288ebfcd6c1e98054219c2c1a0a416ff",
-            "size": "14915005"
-        }
-    },
-    "cuda_cuxxfilt": {
-        "name": "CUDA cuxxfilt",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_cuxxfilt/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "cuda_cuxxfilt/linux-x86_64/cuda_cuxxfilt-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "584b3c29ba719f63684bea9e038a2c1dba1146d535dcc50183dc1578704ceac3",
-            "md5": "0bb625b48b4fd790296204458ff2e962",
-            "size": "52716"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_cuxxfilt/linux-sbsa/cuda_cuxxfilt-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "428827135fe57be512e3cc4f2d61b694a56042c4fc5ab7749150a2ba4f11ba96",
-            "md5": "21950944df8252e847ade0edca405ad6",
-            "size": "49748"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_cuxxfilt/windows-x86_64/cuda_cuxxfilt-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "2ed8e6207ab42db7e9e53011c569bca110e2da339a0487439359906b82f33aed",
-            "md5": "cc1d20075d2cf66614955b2643f9c06c",
-            "size": "192297"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_cuxxfilt/windows-arm64/cuda_cuxxfilt-windows-arm64-13.5.37-archive.zip",
-            "sha256": "58f564912e8dcfc4249d124a2e8fbca452750844251865c73c29a1b76fe215a7",
-            "md5": "3b7a5e0434a3e0021b0be2fd29437161",
-            "size": "187956"
-        }
-    },
-    "cuda_gdb": {
-        "name": "CUDA GDB",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_gdb/LICENSE.txt",
-        "version": "13.5.25",
-        "linux-x86_64": {
-            "relative_path": "cuda_gdb/linux-x86_64/cuda_gdb-linux-x86_64-13.5.25-archive.tar.xz",
-            "sha256": "65d86e2c81dd4d2afcdeef6c839d433aa23f48a4431ccaf5700928853b51855e",
-            "md5": "6a4c229e83a99deb54cfc7a3f1af02fe",
-            "size": "103937480"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_gdb/linux-sbsa/cuda_gdb-linux-sbsa-13.5.25-archive.tar.xz",
-            "sha256": "aeeb8027b9b7cff86964cfec300ca838c5313025a59b967efc3e9d390c4364f6",
-            "md5": "316e29bf33c841de07dd81bb782bba90",
-            "size": "100741252"
-        }
-    },
-    "cuda_nvcc": {
-        "name": "Cuda Nvcc",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nvcc/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "cuda_nvcc/linux-x86_64/cuda_nvcc-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "ac41262734f3c62cd75a502081cfae093b03b846d7f9274d8b1eb41f83209b96",
-            "md5": "9ad70f1450ad78687884c3ed1db082b3",
-            "size": "32870052"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_nvcc/linux-sbsa/cuda_nvcc-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "0c6756fdda5a4c5159dc5181788bd68c9d261e71d6f299ebb241185e113254a3",
-            "md5": "bffbe89507a6cf3d41e73dcbc349050e",
-            "size": "27944812"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_nvcc/windows-x86_64/cuda_nvcc-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "daf9ea2304917ea6426be5fbe0e86c34cccc07c4f593cbc9070da54a8f7f4b27",
-            "md5": "c5a43221cb2c9c7a0062ddcb79f79dce",
-            "size": "34186683"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_nvcc/windows-arm64/cuda_nvcc-windows-arm64-13.5.37-archive.zip",
-            "sha256": "95257306e88e163f6c23ddba8708111db0422ec18b7901e121bfe21acff5ea98",
-            "md5": "b2b57c8e229f964e2e9fc526625e01b8",
-            "size": "31857659"
-        }
-    },
-    "cuda_nvdisasm": {
-        "name": "CUDA nvdisasm",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nvdisasm/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "cuda_nvdisasm/linux-x86_64/cuda_nvdisasm-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "6af64b980dcd571657350949f0843e7f851b32e7294e1c3f1acc294ad327ee6e",
-            "md5": "318e731a7bbbef1755c57e829629ca38",
-            "size": "5060968"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_nvdisasm/linux-sbsa/cuda_nvdisasm-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "db2e69a677a0008932c3d59109b47534cb69076a980d388474bd2ef2906369cf",
-            "md5": "83a09696bab70eb7117b984a776fe0fd",
-            "size": "4993608"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_nvdisasm/windows-x86_64/cuda_nvdisasm-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "8cc7edd8219882d46eabbd6a686fdf7487fbb9faab4b79398051699ff88fa137",
-            "md5": "967a72e73517ec7ffbea8ae458babde3",
-            "size": "5469332"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_nvdisasm/windows-arm64/cuda_nvdisasm-windows-arm64-13.5.37-archive.zip",
-            "sha256": "e0a77929a083702ddadcbff781914614fb33928f62161d17a17f1375b2d4518c",
-            "md5": "96afbf244b5454146cbabb0ba9447677",
-            "size": "5438760"
-        }
-    },
-    "cuda_nvml_dev": {
-        "name": "NVIDIA NVML Development Library",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nvml_dev/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "cuda_nvml_dev/linux-x86_64/cuda_nvml_dev-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "ee538298c74e566b5bdcc1f5960adb1ef4735d7619f14b365740866543a62260",
-            "md5": "b3818d781b98f13699407d61bcd6f7dd",
-            "size": "169112"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_nvml_dev/linux-sbsa/cuda_nvml_dev-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "f75e23e4094672b53a6a96235bd9517a049917c2fa03afa1c54ef86d2e46bf96",
-            "md5": "60968b195963b1889e75715dc0b070ab",
-            "size": "172660"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_nvml_dev/windows-x86_64/cuda_nvml_dev-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "d924e700d70099215e0319e9df61403f0c268a14aaebc1354ff5b6ed5dea8f90",
-            "md5": "16280012f23ce1b1e8060b83d225f2db",
-            "size": "198626"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_nvml_dev/windows-arm64/cuda_nvml_dev-windows-arm64-13.5.37-archive.zip",
-            "sha256": "b163899dc00918585c3bcaf578f1804a306dc534dbb893f65073206767e34d81",
-            "md5": "761fb6e678dad7890ad8bcd2c0fa25ec",
-            "size": "200688"
-        }
-    },
-    "cuda_nvprune": {
-        "name": "CUDA nvprune",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nvprune/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "cuda_nvprune/linux-x86_64/cuda_nvprune-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "f5ba889bbb876021c5f28474d222be535f8b559c7d270a49ab0a4e8965236141",
-            "md5": "fe340f3d2491d8892a29557557479630",
-            "size": "10903676"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_nvprune/linux-sbsa/cuda_nvprune-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "47ec5e923a1e3533f75405f072ee14bba0781c61c759313a1a644d0220c25ff3",
-            "md5": "a151e3e5b1f15f71999cfc7f53bd6170",
-            "size": "9340080"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_nvprune/windows-x86_64/cuda_nvprune-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "01a8fe3f18817df6c718001787eda0bb9368f4144931d1d0a522237e06efc300",
-            "md5": "82486066d50a8ac476f6ae4ecd313857",
-            "size": "11186667"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_nvprune/windows-arm64/cuda_nvprune-windows-arm64-13.5.37-archive.zip",
-            "sha256": "fd036ba387591d07a846b6d28b0f80dc4ba5a48fba368035a077c782948e7159",
-            "md5": "00d759d1784913bf0085d662e0703f4b",
-            "size": "9990173"
-        }
-    },
-    "cuda_nvrtc": {
-        "name": "CUDA NVRTC",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nvrtc/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "cuda_nvrtc/linux-x86_64/cuda_nvrtc-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "aa4df05e6d97304a1443af87690f20a7a38b0fef4169d34cf30c860ba5ee28fa",
-            "md5": "a7fd46d184c0228373f399f104581117",
-            "size": "76824476"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_nvrtc/linux-sbsa/cuda_nvrtc-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "588d2d429bb96ad86826ba4237fafa81d2611568229f8f0d0cb5b738df02f9b8",
-            "md5": "1b7b29ef6dd2ee3fadfb39962fde5531",
-            "size": "71796728"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_nvrtc/windows-x86_64/cuda_nvrtc-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "45d0e8df96de8c78e4d6bbc7dbed3f025b11e551a72595959daaabdb879278da",
-            "md5": "f4919e01637da8e03e2573fa391eee98",
-            "size": "345771129"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_nvrtc/windows-arm64/cuda_nvrtc-windows-arm64-13.5.37-archive.zip",
-            "sha256": "273de63a64bbea79e657693d8c2a7157e3ab6b94048ea757055f625f47235b55",
-            "md5": "9b3ef2fa712fe2db32bb3a2622f284f8",
-            "size": "341623159"
-        }
-    },
-    "cuda_nvtx": {
-        "name": "NVIDIA Tools Extension",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_nvtx/LICENSE.txt",
-        "version": "13.5.25",
-        "linux-x86_64": {
-            "relative_path": "cuda_nvtx/linux-x86_64/cuda_nvtx-linux-x86_64-13.5.25-archive.tar.xz",
-            "sha256": "381e1bf7d753ca4ca28ed30a6840a71c65c5bec8a92468cfc4533929faf8090a",
-            "md5": "602f204398bd1ce873ed9505f4f53476",
-            "size": "127144"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_nvtx/linux-sbsa/cuda_nvtx-linux-sbsa-13.5.25-archive.tar.xz",
-            "sha256": "1ff76bf2e3f3bc173904181c1e895a6f123993207267549c6212b4ebf0c83c2a",
-            "md5": "f5940c1e22fdcc11cca8290824623c0d",
-            "size": "127708"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_nvtx/windows-x86_64/cuda_nvtx-windows-x86_64-13.5.25-archive.zip",
-            "sha256": "99240a67356b4a237146e740be5e77cbed978546844e1046a0e1c9290e937419",
-            "md5": "c58d468a7be7de1144bb4dd2c978e485",
-            "size": "195499"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_nvtx/windows-arm64/cuda_nvtx-windows-arm64-13.5.25-archive.zip",
-            "sha256": "0eabbcf8a81847c44894f6b784289db82b3b3beefb0f2c8434512f059564c636",
-            "md5": "371c396c010c2a9e59e3d3058b62d231",
-            "size": "197506"
-        }
-    },
-    "cuda_opencl": {
-        "name": "CUDA OpenCL",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_opencl/LICENSE.txt",
-        "version": "13.5.25",
-        "linux-x86_64": {
-            "relative_path": "cuda_opencl/linux-x86_64/cuda_opencl-linux-x86_64-13.5.25-archive.tar.xz",
-            "sha256": "151d2a2a1ea2a5d5e10083fcf513e760861c08ee35436d938c6d4b34bce3901d",
-            "md5": "ab4175ad1a116a671670a1d8de48377f",
-            "size": "95200"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_opencl/windows-x86_64/cuda_opencl-windows-x86_64-13.5.25-archive.zip",
-            "sha256": "93c2fb43a3e0e2ebbfe1333a68ed11b1ff48f380992ae33ee97f0322f1c882d5",
-            "md5": "0a88c92e9d0d5b64e54b3f708f34c584",
-            "size": "140991"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_opencl/windows-arm64/cuda_opencl-windows-arm64-13.5.25-archive.zip",
-            "sha256": "234a9ec1cd34c13089d55afcf7711276afc38f497a9c4bacf2d3154d601590cf",
-            "md5": "8944dccce450ed5b9e1af73821a10633",
-            "size": "136660"
-        }
-    },
-    "cuda_profiler_api": {
-        "name": "NVIDIA CUDA Profiler API",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_profiler_api/LICENSE.txt",
-        "version": "13.5.25",
-        "linux-x86_64": {
-            "relative_path": "cuda_profiler_api/linux-x86_64/cuda_profiler_api-linux-x86_64-13.5.25-archive.tar.xz",
-            "sha256": "63dbdc39ef4fc892f94b8f10c65de41fed0fa4a7f5585e418eccdf68674e1976",
-            "md5": "e196bba46d93651c3e35b398bcc13ded",
-            "size": "17116"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_profiler_api/linux-sbsa/cuda_profiler_api-linux-sbsa-13.5.25-archive.tar.xz",
-            "sha256": "bb1e367d8e31aa361ab8b5ec7d3139aa98f4fdde801816641608c46c01f2f184",
-            "md5": "99646b9e31ac6e9340fde2a3fbe007d6",
-            "size": "17112"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_profiler_api/windows-x86_64/cuda_profiler_api-windows-x86_64-13.5.25-archive.zip",
-            "sha256": "af57c44ed06758ae8767dd6a0ff4ceaa85da2a037894981a59c1a9a18e81dfe6",
-            "md5": "ae4c8e420e3aaa4787f6e14fd0e8cf1b",
-            "size": "21250"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_profiler_api/windows-arm64/cuda_profiler_api-windows-arm64-13.5.25-archive.zip",
-            "sha256": "d28a8686980ee2f4604299121cb35e45265c6d730aa1bd3c152a016da543f299",
-            "md5": "0116f0ba1f90d107cf426ce6dc79bcc3",
-            "size": "21733"
-        }
-    },
-    "cuda_sandbox_dev": {
-        "name": "CUDA nvsandboxutils Headers",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_sandbox_dev/LICENSE.txt",
-        "version": "13.5.25",
-        "linux-x86_64": {
-            "relative_path": "cuda_sandbox_dev/linux-x86_64/cuda_sandbox_dev-linux-x86_64-13.5.25-archive.tar.xz",
-            "sha256": "8cd3bb73d50c03627b233e077fd38891d635b85cdfc3c27677c8a6a50fc1e1ae",
-            "md5": "7ae2900211567109360bbe926a6966d1",
-            "size": "30304"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_sandbox_dev/linux-sbsa/cuda_sandbox_dev-linux-sbsa-13.5.25-archive.tar.xz",
-            "sha256": "93d48ac177b9b585e7359a54c4176f497a186d536008310426804d39e31aac41",
-            "md5": "499bdb1126b7812147d8b54da3014c64",
-            "size": "30984"
-        }
-    },
-    "cuda_sanitizer_api": {
-        "name": "CUDA Compute Sanitizer API",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_sanitizer_api/LICENSE.txt",
-        "version": "13.5.25",
-        "linux-x86_64": {
-            "relative_path": "cuda_sanitizer_api/linux-x86_64/cuda_sanitizer_api-linux-x86_64-13.5.25-archive.tar.xz",
-            "sha256": "483451f82bc238002cd569f8595305d3fc023cd9d36398d033a40edb96b5bcbf",
-            "md5": "8d873eb02fcbf6e3ee986d5643b7ed2c",
-            "size": "11209380"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_sanitizer_api/linux-sbsa/cuda_sanitizer_api-linux-sbsa-13.5.25-archive.tar.xz",
-            "sha256": "bfa752a2033f2abccccacced35055a12852a4b6da18d8b100789f09fbec312c5",
-            "md5": "26314da19dd13025d756f44dcabd0a6d",
-            "size": "7974152"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_sanitizer_api/windows-x86_64/cuda_sanitizer_api-windows-x86_64-13.5.25-archive.zip",
-            "sha256": "c21d333e8beb31c74eb8f6369602fad9662d26ef092e937fe84ffe1a94436b8e",
-            "md5": "7ddb2879a8d25afb2987cba443c1df5b",
-            "size": "11191236"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_sanitizer_api/windows-arm64/cuda_sanitizer_api-windows-arm64-13.5.25-archive.zip",
-            "sha256": "b413b33d10f6aa306f3a9b1b8b1ba6bbcce9bb5564e1e6626eea138833d365e8",
-            "md5": "d40b6c8e2e090381608fd16413b3ec3f",
-            "size": "9814823"
-        }
-    },
-    "cuda_tileiras": {
-        "name": "CUDA TileIR Assembler",
-        "license": "CUDA Toolkit",
-        "license_path": "cuda_tileiras/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "cuda_tileiras/linux-x86_64/cuda_tileiras-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "3fa783dd62c167307992e04cdb8ea15a75e3826d592694e129e24d174d4731df",
-            "md5": "ef3119c92bd86d2b2b96349d20e747dd",
-            "size": "29680840"
-        },
-        "linux-sbsa": {
-            "relative_path": "cuda_tileiras/linux-sbsa/cuda_tileiras-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "355e2f1c807b6706fb52a15b55f15bd82c5d90effdd4ef2403204ce11c661608",
-            "md5": "b2062f78adbb59cec5a33446fc394929",
-            "size": "26812656"
-        },
-        "windows-x86_64": {
-            "relative_path": "cuda_tileiras/windows-x86_64/cuda_tileiras-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "518dd84c9ee760d9a4b0e3ea9cdbf0570ada11bd8764ac64ba20dd109e25a043",
-            "md5": "9af05c90fb8c94231e6d94de0f344c4e",
-            "size": "34713857"
-        },
-        "windows-arm64": {
-            "relative_path": "cuda_tileiras/windows-arm64/cuda_tileiras-windows-arm64-13.5.37-archive.zip",
-            "sha256": "bb2fc58d67f0b1a41846d850f9fda5b209fcbcc804fd8e541a203f5a6c0674e3",
-            "md5": "f0c1627feaf72bff1423144d78d6426a",
-            "size": "30852546"
-        }
-    },
-    "libcublas": {
-        "name": "CUDA cuBLAS",
-        "license": "CUDA Toolkit",
-        "license_path": "libcublas/LICENSE.txt",
-        "version": "13.10.0.20",
-        "linux-x86_64": {
-            "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-13.10.0.20-archive.tar.xz",
-            "sha256": "6da2dd456733bc45235e344a6e6aab3e8f43fb775a835c5dc432f4a1fc9f93d2",
-            "md5": "43b8b9cba8fcec6b4163b75a4bc84d61",
-            "size": "888132896"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-13.10.0.20-archive.tar.xz",
-            "sha256": "b3bd7cff0eeb8b114164534a5c92c1496917dac65653c4e51d29b63d55cd42d6",
-            "md5": "b8e8e2d0c0bf3018406f0752607aa505",
-            "size": "1114518548"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcublas/windows-x86_64/libcublas-windows-x86_64-13.10.0.20-archive.zip",
-            "sha256": "468d90ff5680fd08fd9130e6e443c6e0c934f2f98b6ae4189960b9d9039e8969",
-            "md5": "272a59849558f97e38bcc2b02229a106",
-            "size": "426404439"
-        },
-        "windows-arm64": {
-            "relative_path": "libcublas/windows-arm64/libcublas-windows-arm64-13.10.0.20-archive.zip",
-            "sha256": "346c7a5a18b2b1955b48d8a9daf7b7090eba3175e3b721538b2b41ac61954685",
-            "md5": "e16dae01097dd6a9af7fe3726581c97d",
-            "size": "279913616"
-        }
-    },
-    "libcudla": {
-        "name": "cuDLA",
-        "license": "CUDA Toolkit",
-        "license_path": "libcudla/LICENSE.txt",
-        "version": "13.5.25",
-        "linux-sbsa": {
-            "relative_path": "libcudla/linux-sbsa/libcudla-linux-sbsa-13.5.25-archive.tar.xz",
-            "sha256": "7f3206b8db09d8692866cc444eecbb49a8fe970ef94bf0b30f749625403a6588",
-            "md5": "7f216b42d135c0d0181797498e5ed37c",
-            "size": "40508"
-        },
-        "windows-arm64": {
-            "relative_path": "libcudla/windows-arm64/libcudla-windows-arm64-13.5.25-archive.zip",
-            "sha256": "92e36696406562635e24a079822cf3b0c559932622e743a5bb4ecf073fae6a24",
-            "md5": "886112e034e8fb452f5f26129f91e1ca",
-            "size": "89529"
-        }
-    },
-    "libcufft": {
-        "name": "CUDA cuFFT",
-        "license": "CUDA Toolkit",
-        "license_path": "libcufft/LICENSE.txt",
-        "version": "12.5.0.14",
-        "linux-x86_64": {
-            "relative_path": "libcufft/linux-x86_64/libcufft-linux-x86_64-12.5.0.14-archive.tar.xz",
-            "sha256": "a1d046fc32fec7c2484baad25b22252b0fff770cd698968bd826da51c22a0a01",
-            "md5": "00265614071804df82353725f1a8f399",
-            "size": "256058228"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcufft/linux-sbsa/libcufft-linux-sbsa-12.5.0.14-archive.tar.xz",
-            "sha256": "583d0768db8329ec4b7dd8a5213ab14646baa9663b52617f6dcb8e90fc2cf6c3",
-            "md5": "c7dff946916b58b329e1234d71517455",
-            "size": "255248204"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcufft/windows-x86_64/libcufft-windows-x86_64-12.5.0.14-archive.zip",
-            "sha256": "b4d06d735b8565f9eb1c5ff156078e8c240eb025a158f951a99cc0cc04712f3b",
-            "md5": "f4998c9a5555b8640b218a22d1b6756d",
-            "size": "163129974"
-        },
-        "windows-arm64": {
-            "relative_path": "libcufft/windows-arm64/libcufft-windows-arm64-12.5.0.14-archive.zip",
-            "sha256": "96d6b5496e3a1ed692f079338ef4c5f393f4652cce72088b8e5ea2beebfcdc32",
-            "md5": "342d1def9237b832c25e910b328f03a5",
-            "size": "165391571"
-        }
-    },
-    "libcufile": {
-        "name": "CUDA cuFile",
-        "license": "CUDA Toolkit",
-        "license_path": "libcufile/LICENSE.txt",
-        "version": "1.20.0.107",
-        "linux-x86_64": {
-            "relative_path": "libcufile/linux-x86_64/libcufile-linux-x86_64-1.20.0.107-archive.tar.xz",
-            "sha256": "7451c8fab65b9760634fd8ea218ff8818aa5e41017eea728d6f64756fdee6766",
-            "md5": "d79333b0cf7b9916981f1dc3554227b4",
-            "size": "44666820"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcufile/linux-sbsa/libcufile-linux-sbsa-1.20.0.107-archive.tar.xz",
-            "sha256": "27f076a3e62ed2907df7bfe7f3612188f3bb635d2a18f115f008554e25e204dc",
-            "md5": "0c88544543470d976814c9c2011bae6d",
-            "size": "44179924"
-        }
-    },
-    "libcuobjclient": {
-        "name": "CUDA cuObject Client",
-        "license": "CUDA Toolkit",
-        "license_path": "libcuobjclient/LICENSE.txt",
-        "version": "1.4.0.107",
-        "linux-x86_64": {
-            "relative_path": "libcuobjclient/linux-x86_64/libcuobjclient-linux-x86_64-1.4.0.107-archive.tar.xz",
-            "sha256": "fdeb16b87f443e1bdde9cb22ffb5d86b0bc20f98457a246bce9a2b689e37d714",
-            "md5": "5823437f4702c1599358be05b445226a",
-            "size": "85060"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcuobjclient/linux-sbsa/libcuobjclient-linux-sbsa-1.4.0.107-archive.tar.xz",
-            "sha256": "4b777583d3c80c00caa3fb97f2af76dc1e74b877255760e92f61c31686f8ca98",
-            "md5": "4bca58619d0b31624b8edc0fba37b7d9",
-            "size": "81848"
-        }
-    },
-    "libcurand": {
-        "name": "NVIDIA cuRAND library",
-        "license": "CUDA Toolkit",
-        "license_path": "libcurand/LICENSE.txt",
-        "version": "10.4.5.25",
-        "linux-x86_64": {
-            "relative_path": "libcurand/linux-x86_64/libcurand-linux-x86_64-10.4.5.25-archive.tar.xz",
-            "sha256": "b58397cff0012cf2d143fca148aa7a58831b758cfaf2d4433f35cf267ea9b19b",
-            "md5": "4f7d34b85eb101cdaa42ca9ca7c8e9e2",
-            "size": "85842836"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcurand/linux-sbsa/libcurand-linux-sbsa-10.4.5.25-archive.tar.xz",
-            "sha256": "fcf8d0c2fe951547ca128014aa167b1cfc78c3cf40fe5463c02786b480cecdff",
-            "md5": "244859873e31ff488120f0a27a2d6ae7",
-            "size": "86568408"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcurand/windows-x86_64/libcurand-windows-x86_64-10.4.5.25-archive.zip",
-            "sha256": "4af31d6f7c560a01c3bc6eb565b23eab88c77ab648738596c324d29c1e99d43e",
-            "md5": "a79ca7f7c2d16e9eb89ce65ca28dffde",
-            "size": "76542312"
-        },
-        "windows-arm64": {
-            "relative_path": "libcurand/windows-arm64/libcurand-windows-arm64-10.4.5.25-archive.zip",
-            "sha256": "39495f3b4073236b8ad906ab22c3413192da76885ded7cf9be2d8aab17936f96",
-            "md5": "b07d30f5e38277a0d800242c36b94f92",
-            "size": "77110169"
-        }
-    },
-    "libcusolver": {
-        "name": "CUDA cuSOLVER",
-        "license": "CUDA Toolkit",
-        "license_path": "libcusolver/LICENSE.txt",
-        "version": "12.4.1.2",
-        "linux-x86_64": {
-            "relative_path": "libcusolver/linux-x86_64/libcusolver-linux-x86_64-12.4.1.2-archive.tar.xz",
-            "sha256": "4076e52e50aa2e09b04ef464be65a7a16df64f29a6334fb34a9646e57fe406e4",
-            "md5": "2e05d0218d4ec96f9d8ae2fef64544c0",
-            "size": "418080612"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcusolver/linux-sbsa/libcusolver-linux-sbsa-12.4.1.2-archive.tar.xz",
-            "sha256": "8b84627b305ac7b0551ecaba91fecefd81c5191826c556d6234387f2f569e074",
-            "md5": "43a584a6028b1d35491d36099e69ac5d",
-            "size": "464509084"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcusolver/windows-x86_64/libcusolver-windows-x86_64-12.4.1.2-archive.zip",
-            "sha256": "86371f8667bdedbf00806f62e270c7297d3009dc0784fb030eca3e3e3fffe64e",
-            "md5": "a17129ac1293db5063dc7b8bcd34dc0c",
-            "size": "275001246"
-        },
-        "windows-arm64": {
-            "relative_path": "libcusolver/windows-arm64/libcusolver-windows-arm64-12.4.1.2-archive.zip",
-            "sha256": "f973a0b1c5507068fac63d9c57667ed3dbb07c3d8ba25d7d7a403c799f9814dd",
-            "md5": "5c2764fd37c143093a8cad3c4a08d9aa",
-            "size": "103409169"
-        }
-    },
-    "libcusparse": {
-        "name": "NVIDIA cuSPARSE library",
-        "license": "CUDA Toolkit",
-        "license_path": "libcusparse/LICENSE.txt",
-        "version": "12.9.4.2",
-        "linux-x86_64": {
-            "relative_path": "libcusparse/linux-x86_64/libcusparse-linux-x86_64-12.9.4.2-archive.tar.xz",
-            "sha256": "bc90a058028deb92f5c22f60d68a82bb6bb6ecff7bdb480591c99fe81d4cef2c",
-            "md5": "22aaa93259de8ce70233abbb93e48525",
-            "size": "657850312"
-        },
-        "linux-sbsa": {
-            "relative_path": "libcusparse/linux-sbsa/libcusparse-linux-sbsa-12.9.4.2-archive.tar.xz",
-            "sha256": "cce09efaa0bb8f4d367f3225a3bbf059bb1e7f43e785ceb9feadfe27e005fe3d",
-            "md5": "6087b5a103a2c9915ad9add7409ea612",
-            "size": "657881096"
-        },
-        "windows-x86_64": {
-            "relative_path": "libcusparse/windows-x86_64/libcusparse-windows-x86_64-12.9.4.2-archive.zip",
-            "sha256": "436f953e4fb928989335a297c2f9de7399d36285e95a75bc45f07ea9dd12f383",
-            "md5": "574c28e8021125a6211e21c3efb855ca",
-            "size": "228365474"
-        },
-        "windows-arm64": {
-            "relative_path": "libcusparse/windows-arm64/libcusparse-windows-arm64-12.9.4.2-archive.zip",
-            "sha256": "d01a5dbbabf5fa37f20b83481952ad0550c9713fd28b1bc9eb53ae980604323a",
-            "md5": "06e1c5a6e55e9f6a98e4cd91f81e2566",
-            "size": "228073051"
-        }
-    },
-    "libnpp": {
-        "name": "CUDA NPP",
-        "license": "CUDA Toolkit",
-        "license_path": "libnpp/LICENSE.txt",
-        "version": "13.2.0.93",
-        "linux-x86_64": {
-            "relative_path": "libnpp/linux-x86_64/libnpp-linux-x86_64-13.2.0.93-archive.tar.xz",
-            "sha256": "545272cbc72db92b0a0148c80cc4032122ad93f3a748179659f43f08ae8a16b1",
-            "md5": "c96c61febebf1a02c5da05fd59ac8f10",
-            "size": "263838644"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnpp/linux-sbsa/libnpp-linux-sbsa-13.2.0.93-archive.tar.xz",
-            "sha256": "ca332c266ef903f6535a2b35cb7836a6f8fafd2037efab222a5f4d2821f597d3",
-            "md5": "375339222820224fd4849e98a1514954",
-            "size": "294224284"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnpp/windows-x86_64/libnpp-windows-x86_64-13.2.0.93-archive.zip",
-            "sha256": "a99f6637db41b87e6b350049fbd82f60aa85404ba11740bdacbfb4422d85714d",
-            "md5": "acd97528ff73c948b7a7566bba73dda6",
-            "size": "149764217"
-        },
-        "windows-arm64": {
-            "relative_path": "libnpp/windows-arm64/libnpp-windows-arm64-13.2.0.93-archive.zip",
-            "sha256": "65d8cfa9cdbebae53b22d4589c2904d23d0c2c3ed80a32f8a3d5ff445cb1eaf3",
-            "md5": "3c8d4ba0796c2b3839f9cec4aa125e33",
-            "size": "430412202"
-        }
-    },
-    "libnvfatbin": {
-        "name": "NVIDIA fatbin library",
-        "license": "CUDA Toolkit",
-        "license_path": "libnvfatbin/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "libnvfatbin/linux-x86_64/libnvfatbin-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "01fd609d8c55b8dc61dec3e658c423d0cc32a36b3d58f5baf981886bbdac85e0",
-            "md5": "6f6e1d66ecad731c7201bbad596c1e00",
-            "size": "479076"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnvfatbin/linux-sbsa/libnvfatbin-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "b95a3220313b549c8e9dcf7f0f0c3b8e21271bb9f1b5c83a692a5f81fa9f736e",
-            "md5": "854978c12b9a705bfb204e67c79126c9",
-            "size": "455948"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnvfatbin/windows-x86_64/libnvfatbin-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "6a9b69393380596f15682bce4326cf0f314cb9041cb5cb9451a6b3957fe6040f",
-            "md5": "af4899c40b9b81e52971fc067738175a",
-            "size": "2258398"
-        },
-        "windows-arm64": {
-            "relative_path": "libnvfatbin/windows-arm64/libnvfatbin-windows-arm64-13.5.37-archive.zip",
-            "sha256": "354eae8b0cdee659d107547c6438cfb67dcd5c6482e0a27ff80b086c1f0247a3",
-            "md5": "c9eac78b27e05c1ffece2f168da9dd76",
-            "size": "2346019"
-        }
-    },
-    "libnvjitlink": {
-        "name": "NVIDIA compiler library for JIT LTO functionality",
-        "license": "CUDA Toolkit",
-        "license_path": "libnvjitlink/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "libnvjitlink/linux-x86_64/libnvjitlink-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "0b864b178368f295f01d80a4744013833fe0a6beeb67e5390dcda1070dd91cdf",
-            "md5": "d5fe01f1f1aa326491d522814b3809c0",
-            "size": "63286752"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnvjitlink/linux-sbsa/libnvjitlink-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "059a68dec254768b223b1a0d834eac085109ef5e564fb221d2a01d83933947a8",
-            "md5": "c43bb775a6d6de2a00ce8dadfd4ab9b8",
-            "size": "59095480"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnvjitlink/windows-x86_64/libnvjitlink-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "534b030b7a5bd095e9b2b53e86a0d5b33a9aa81f378c853d5db85696918a1a91",
-            "md5": "f9b038ee2a90e9fb47173f1608539b6e",
-            "size": "301568841"
-        },
-        "windows-arm64": {
-            "relative_path": "libnvjitlink/windows-arm64/libnvjitlink-windows-arm64-13.5.37-archive.zip",
-            "sha256": "2a025b50ddb9a83e5da6031bfa0755fababe6062af254df84c95b5cfdb9eff36",
-            "md5": "df9a200c10a0eaef2e7a3b36d073aba6",
-            "size": "298909966"
-        }
-    },
-    "libnvjpeg": {
-        "name": "CUDA nvJPEG",
-        "license": "CUDA Toolkit",
-        "license_path": "libnvjpeg/LICENSE.txt",
-        "version": "13.3.2.43",
-        "linux-x86_64": {
-            "relative_path": "libnvjpeg/linux-x86_64/libnvjpeg-linux-x86_64-13.3.2.43-archive.tar.xz",
-            "sha256": "43793997b5c21929a31a0fa8d3a1fa4f20c20ac519d5b0dd3969166ea2f55cf3",
-            "md5": "7dc76b4e938678fa5108daf76f5731bc",
-            "size": "3739216"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnvjpeg/linux-sbsa/libnvjpeg-linux-sbsa-13.3.2.43-archive.tar.xz",
-            "sha256": "431e9715e9f7b719abd6957c51d7d33b0d392cc397d5bf6bec3a18fb923aa19d",
-            "md5": "5eddc520b87bfa07eb54ee09ad3aabd4",
-            "size": "3889964"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnvjpeg/windows-x86_64/libnvjpeg-windows-x86_64-13.3.2.43-archive.zip",
-            "sha256": "f33c0dc9aa6424347ccbd68f5a3f14c2aab5f5849214a9bb3be92ae104222d1b",
-            "md5": "0b7ff854ccfe2a4f5665b523ec3aedc3",
-            "size": "3128292"
-        },
-        "windows-arm64": {
-            "relative_path": "libnvjpeg/windows-arm64/libnvjpeg-windows-arm64-13.3.2.43-archive.zip",
-            "sha256": "38f3267f6b8451cbf53262daec432ac18f549b8087f25201d37bd776e5697956",
-            "md5": "43be9a92b79d444fa269058ac385eb0f",
-            "size": "3167172"
-        }
-    },
-    "libnvptxcompiler": {
-        "name": "CUDA nvPTXCompiler",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "libnvptxcompiler/linux-x86_64/libnvptxcompiler-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "e92761c2c83fdbe1c582aab568e684371c3023e88b7b4c6fb3d92e3feb160b67",
-            "md5": "db529e06efb37ad3b6682f7ea4d9267a",
-            "size": "13662164"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnvptxcompiler/linux-sbsa/libnvptxcompiler-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "8f5503e8a7ced0e676ce327eb83f5a1650b59f54d66e6cf704d2d4ee9583eb2d",
-            "md5": "9ad74e32f9c087e9d87d85debcd89cfa",
-            "size": "13802368"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnvptxcompiler/windows-x86_64/libnvptxcompiler-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "830ec07b03aa0c4fc99932af62bf97e9eb0ecd06a4abe77d76f1907178aab0e3",
-            "md5": "dba685bbb0f686f564a36be4861f44b5",
-            "size": "48378240"
-        },
-        "windows-arm64": {
-            "relative_path": "libnvptxcompiler/windows-arm64/libnvptxcompiler-windows-arm64-13.5.37-archive.zip",
-            "sha256": "678b11ef15fe634a89214b4c2d9fba620b5e64ba225475797374a344a0486206",
-            "md5": "b2cd8c2e81ebf97f31e6a2806c65a0c1",
-            "size": "45092115"
-        }
-    },
-    "libnvvm": {
-        "name": "CUDA NVVM",
-        "license": "CUDA Toolkit",
-        "license_path": "libnvvm/LICENSE.txt",
-        "version": "13.5.37",
-        "linux-x86_64": {
-            "relative_path": "libnvvm/linux-x86_64/libnvvm-linux-x86_64-13.5.37-archive.tar.xz",
-            "sha256": "8dd4866e387f0ce2259e8dcc91bebdbb59f84c6d4505b3bba46ae91b9a11dd16",
-            "md5": "28bd580aa326d27b3210e1231c59ae14",
-            "size": "52563848"
-        },
-        "linux-sbsa": {
-            "relative_path": "libnvvm/linux-sbsa/libnvvm-linux-sbsa-13.5.37-archive.tar.xz",
-            "sha256": "6c79308860d5eb47c6dd3693652a4d7cd430050438d31d5f036aa0b19583f2ea",
-            "md5": "ebb858ed94cc929fc024c635a793a82d",
-            "size": "46530836"
-        },
-        "windows-x86_64": {
-            "relative_path": "libnvvm/windows-x86_64/libnvvm-windows-x86_64-13.5.37-archive.zip",
-            "sha256": "0cb16fa041acd156b3654b66f182f65373a4ebfd4c2353ce7303f4d1b1eb88b2",
-            "md5": "31764d2212485c6a2b917fa0b0fd393c",
-            "size": "62714896"
-        },
-        "windows-arm64": {
-            "relative_path": "libnvvm/windows-arm64/libnvvm-windows-arm64-13.5.37-archive.zip",
-            "sha256": "69c107867727c4bc2d52c4db8307256ec6f5207eeb466526d774bd8bc390208e",
-            "md5": "6b2e5adf5c715671889618bc17a64446",
-            "size": "58373006"
-        }
-    },
-    "nsight_compute": {
-        "name": "Nsight Compute",
-        "license": "NVIDIA SLA",
-        "license_path": "nsight_compute/LICENSE.txt",
-        "version": "2026.4.0.10",
-        "linux-x86_64": {
-            "relative_path": "nsight_compute/linux-x86_64/nsight_compute-linux-x86_64-2026.4.0.10-archive.tar.xz",
-            "sha256": "927ad81784fc73ff266f6b910995369637a795aad4e3e9312941239b37c9caa7",
-            "md5": "90b2439a2c5baa3fe1fa62ef46c21519",
-            "size": "409922108"
-        },
-        "linux-sbsa": {
-            "relative_path": "nsight_compute/linux-sbsa/nsight_compute-linux-sbsa-2026.4.0.10-archive.tar.xz",
-            "sha256": "2acdb1e2bed81627cf60c949a1e8a3217d2a665604502e1ec8ac599c0a3ab0d7",
-            "md5": "cb5e2a466d44fb3c7d66a99a3dc8268c",
-            "size": "210275492"
-        },
-        "windows-x86_64": {
-            "relative_path": "nsight_compute/windows-x86_64/nsight_compute-windows-x86_64-2026.4.0.10-archive.zip",
-            "sha256": "10be1c9064f374a35bede1a4fc4a7c512ae7315b81c109fdd05da6de81d7c57e",
-            "md5": "5657368ac0a77622462c7e192ace0ee5",
-            "size": "504820144"
-        },
-        "windows-arm64": {
-            "relative_path": "nsight_compute/windows-arm64/nsight_compute-windows-arm64-2026.4.0.10-archive.zip",
-            "sha256": "782d3ed8b6163f24d4795200ead651263adb62e4a0c8288b31cf06f197cc2300",
-            "md5": "191eeb1d4038b9e35b073c1276cdb3e8",
-            "size": "469830815"
-        }
-    },
-    "nsight_systems": {
-        "name": "Nsight Systems",
-        "license": "NVIDIA SLA",
-        "license_path": "nsight_systems/LICENSE.txt",
-        "version": "2026.5.2.323",
-        "linux-x86_64": {
-            "relative_path": "nsight_systems/linux-x86_64/nsight_systems-linux-x86_64-2026.5.2.323-archive.tar.xz",
-            "sha256": "09689609f34fb4e6b1a26935605630dfb8da273d3fba11cdbd356ea1e7f0e342",
-            "md5": "f531177aba5deecb5f689b3d050c0fd4",
-            "size": "1215082728"
-        },
-        "linux-sbsa": {
-            "relative_path": "nsight_systems/linux-sbsa/nsight_systems-linux-sbsa-2026.5.2.323-archive.tar.xz",
-            "sha256": "0d9b91f19f59bd90f0329c54084ec728e3794da04ccd2614ab5e70c44ed64b9b",
-            "md5": "1a1d755f45c2f68cb28182d9b2cb58fd",
-            "size": "1196448992"
-        },
-        "windows-x86_64": {
-            "relative_path": "nsight_systems/windows-x86_64/nsight_systems-windows-x86_64-2026.5.2.323-archive.zip",
-            "sha256": "560dfcc40a07fc6ec77e09c71a2c67aaebdc45eb286e2b0f8169ad96168c21d7",
-            "md5": "3aea736ed88249dd881f46341b3be2f9",
-            "size": "671509559"
-        },
-        "windows-arm64": {
-            "relative_path": "nsight_systems/windows-arm64/nsight_systems-windows-arm64-2026.5.2.323-archive.zip",
-            "sha256": "ffeac5f50c5a4f6e68f225346410ba005b4e21dbca40fc25a8d012bcd32eb737",
-            "md5": "2362ee22f976059edd989261b93101e5",
-            "size": "671494443"
-        }
-    },
-    "nsight_vse": {
-        "name": "Nsight Visual Studio Edition (VSE)",
-        "license": "NVIDIA SLA",
-        "license_path": "nsight_vse/LICENSE.txt",
-        "version": "2026.4.0.26265",
-        "windows-x86_64": {
-            "relative_path": "nsight_vse/windows-x86_64/nsight_vse-windows-x86_64-2026.4.0.26265-archive.zip",
-            "sha256": "dca13b99df537391b595882de6b02d2f89e01632bab7ea8e6cae7abfd1bde52c",
-            "md5": "0a60ac981a30e38f91df5084bf458658",
-            "size": "83630939"
-        },
-        "windows-arm64": {
-            "relative_path": "nsight_vse/windows-arm64/nsight_vse-windows-arm64-2026.4.0.26265-archive.zip",
-            "sha256": "6ab69b9f228ff34c2b062c06597d036813002dd4d6a231072783823df209a0a2",
-            "md5": "951481c4e5ead3807751c97ad4a144b7",
-            "size": "78885102"
-        }
-    },
-    "visual_studio_integration": {
-        "name": "CUDA Visual Studio Integration",
-        "license": "CUDA Toolkit",
-        "license_path": "visual_studio_integration/LICENSE.txt",
-        "version": "13.5.25",
-        "windows-x86_64": {
-            "relative_path": "visual_studio_integration/windows-x86_64/visual_studio_integration-windows-x86_64-13.5.25-archive.zip",
-            "sha256": "3ff42d78433262fac385eb264c16b202b8c8b1fc6b3840ac44ac5c2f0bfb35b8",
-            "md5": "47c83aca226890ac4974f7c770512920",
-            "size": "890649"
-        },
-        "windows-arm64": {
-            "relative_path": "visual_studio_integration/windows-arm64/visual_studio_integration-windows-arm64-13.5.25-archive.zip",
-            "sha256": "12789d8b2c04c5af90fe74dd484b92e00cb6a0eb86ddfad43ccb586d8c3b70a5",
-            "md5": "8c483c9566da444163daeb4ae3d422b0",
-            "size": "889410"
-        }
-    }
-}
\ No newline at end of file
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.5.1.json b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.5.1.json
new file mode 100644
index 000000000000..3dc5710246ec
--- /dev/null
+++ b/pkgs/development/cuda-modules/_cuda/manifests/cuda/redistrib_13.5.1.json
@@ -0,0 +1,1055 @@
+{
+    "release_date": "2026-12-07",
+    "release_label": "13.5.1",
+    "release_product": "cuda",
+    "cccl": {
+        "name": "CXX Core Compute Libraries",
+        "license": "CCCL EULA",
+        "license_path": "cccl/LICENSE.txt",
+        "version": "13.3.5.0.6",
+        "linux-x86_64": {
+            "relative_path": "cccl/linux-x86_64/cccl-linux-x86_64-13.3.5.0.6-archive.tar.xz",
+            "sha256": "5139f641e72df6b0c64ee9e68cabaeafa9a5e36a4b1f7d370a1dc0dac62dd72f",
+            "md5": "c3466aa1710deb7ee0ef8f2abf15123e",
+            "size": "1486800"
+        },
+        "linux-sbsa": {
+            "relative_path": "cccl/linux-sbsa/cccl-linux-sbsa-13.3.5.0.6-archive.tar.xz",
+            "sha256": "c308969d8ad6de704c3f8be9ccf5ff2c9b40dd6e23b43b6e4057d255779d5ada",
+            "md5": "8ded656840c6cd9e0427d2365ff6d917",
+            "size": "1486484"
+        },
+        "windows-x86_64": {
+            "relative_path": "cccl/windows-x86_64/cccl-windows-x86_64-13.3.5.0.6-archive.zip",
+            "sha256": "33b31a28db58aff9bd0a60a53e8424086b65da0684dade8f3c81ff2ff6f6a563",
+            "md5": "5a138f284961222609ab7d6cc57c8a64",
+            "size": "4220625"
+        },
+        "windows-arm64": {
+            "relative_path": "cccl/windows-arm64/cccl-windows-arm64-13.3.5.0.6-archive.zip",
+            "sha256": "b640d71365ed2f0c70de918f41ded5e84474f773cefeff094f395c5d1e5a7a53",
+            "md5": "e54d01731bf806dbb3f3e6e02ef30038",
+            "size": "4154100"
+        }
+    },
+    "cuda_compat_orin": {
+        "name": "CUDA compat orin L4T",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_compat_orin/LICENSE.txt",
+        "version": "13.5.48883410",
+        "linux-sbsa": {
+            "relative_path": "cuda_compat_orin/linux-sbsa/cuda_compat_orin-linux-sbsa-13.5.48883410-archive.tar.xz",
+            "sha256": "f69cf331b8412630778f1787ab13b97f968b29bcd12e7a2ab16a57409685fe33",
+            "md5": "fb1db8be8a106ff3bf9758f0c66c1f33",
+            "size": "91647692"
+        }
+    },
+    "cuda_crt": {
+        "name": "CUDA CRT",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_crt/LICENSE.txt",
+        "version": "13.5.79",
+        "linux-x86_64": {
+            "relative_path": "cuda_crt/linux-x86_64/cuda_crt-linux-x86_64-13.5.79-archive.tar.xz",
+            "sha256": "4112b29757a19e88b2a3e580575f067b16e2699d331b4323967ee1951bc7be5c",
+            "md5": "a6e7950dea3797533a5003748e64223e",
+            "size": "108992"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_crt/linux-sbsa/cuda_crt-linux-sbsa-13.5.79-archive.tar.xz",
+            "sha256": "8fbdf0f620f8a899afb39f4b6f246f4c27e68cdf1c6658fade3e019fe29ffb82",
+            "md5": "da7f32ee42e776050c22326ce17c306b",
+            "size": "108964"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_crt/windows-x86_64/cuda_crt-windows-x86_64-13.5.79-archive.zip",
+            "sha256": "e4e5bd6e8cdacc935e85c82c26fca462cbfdd13eb73b6b4928e96c3f1cadcde9",
+            "md5": "0a69978aeebfbf12433f6e27bf89d470",
+            "size": "177779"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_crt/windows-arm64/cuda_crt-windows-arm64-13.5.79-archive.zip",
+            "sha256": "711fd5ef00d43375ea01d839e1c898dfb259d9478b5a91f1cd92eb824378a917",
+            "md5": "8ebbe949c7cb2bff7c846a520efc7d5d",
+            "size": "177719"
+        }
+    },
+    "cuda_ctadvisor": {
+        "name": "ctadvisor",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_ctadvisor/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_ctadvisor/linux-x86_64/cuda_ctadvisor-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "c89fa5700daa08c80d1f4c0b787b71130e23ae7c5e0bf90ea817c50c959df15d",
+            "md5": "16f8c3d5388bd8bdb4331b9f73414017",
+            "size": "848348"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_ctadvisor/linux-sbsa/cuda_ctadvisor-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "d468cc9acd8ff45df7631b502b6a3b2cecc75681bb6bf2d87cae943ef8bf3f53",
+            "md5": "5d7356b31ed106351f54b91f266dcf15",
+            "size": "731612"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_ctadvisor/windows-x86_64/cuda_ctadvisor-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "d62f051ae3c5197e6e9cdafe455291f654c564b0aa3728d041e2c7d20a87edb2",
+            "md5": "a8dab3d149598a8cabdc4d7346152f0f",
+            "size": "867635"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_ctadvisor/windows-arm64/cuda_ctadvisor-windows-arm64-13.5.76-archive.zip",
+            "sha256": "418416f0280bb93b49f44eb19a1edecf74e73399978f47a7e8a422c97dccba4c",
+            "md5": "d1b6fd05dc08e3b02b4493727e732450",
+            "size": "745908"
+        }
+    },
+    "cuda_cudart": {
+        "name": "CUDA Runtime (cudart)",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cudart/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_cudart/linux-x86_64/cuda_cudart-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "f1d6e5fa74d91c7c18ebeeb13d0067530ad288b6b173b643167a97b8870a3826",
+            "md5": "69a390aff8e72e63ba306c60a1054624",
+            "size": "1695564"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cudart/linux-sbsa/cuda_cudart-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "42f1947f492108f78810b4e8c02cab1325724f5739218f2f5406f0a036992c88",
+            "md5": "2b064efd9d2b05029b0dac1e29a568ca",
+            "size": "1696720"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cudart/windows-x86_64/cuda_cudart-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "63e35198e7eb0a07d109dd57806eeadc35df4234b18a0005e95243268a6309fa",
+            "md5": "69e0d526f4c2e845fedc84096ab96df9",
+            "size": "2803482"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_cudart/windows-arm64/cuda_cudart-windows-arm64-13.5.76-archive.zip",
+            "sha256": "980c3bce1cbd91c662bfabf8206e6ac09492144110fcecd3fee03468eb7ada4a",
+            "md5": "bdf71ae48fe110be69645fbf2303f2fa",
+            "size": "2782058"
+        }
+    },
+    "cuda_culibos": {
+        "name": "CUDA MATH Library (cuda culibos)",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_culibos/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_culibos/linux-x86_64/cuda_culibos-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "72eab9a2c664fcd20229dee662c9f021a9c6a29ad2b2621e45bab0cadc337784",
+            "md5": "5ce1d15ceb442dd11837d3bde9e55ce9",
+            "size": "25228"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_culibos/linux-sbsa/cuda_culibos-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "de69126e627a5b70d29d9864dd0b07a847c0850c2f72e24211ef66ecf3915bbc",
+            "md5": "d62579593f82092907e620be85a34113",
+            "size": "25224"
+        }
+    },
+    "cuda_cuobjdump": {
+        "name": "CUDA cuobjdump",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cuobjdump/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_cuobjdump/linux-x86_64/cuda_cuobjdump-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "f99aec216ff53cf22a0bee107dc990589274f5c315fd99e79ac8d72967bf0a7b",
+            "md5": "4880c33b5fd32af22b56d695af721d26",
+            "size": "245476"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cuobjdump/linux-sbsa/cuda_cuobjdump-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "c4434b280912e8a7e921acce67d2808e3afe37e5f641844c96fd1e9a90726ba2",
+            "md5": "f8ecebf71ae194d45d8dbf7896083f8d",
+            "size": "273448"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cuobjdump/windows-x86_64/cuda_cuobjdump-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "e12226a285f4bdab436b2cb2b127716bf5c5ab901a4f7ee6ea6bf6314484050c",
+            "md5": "14cae45582dd41acf74fd37fddfc3290",
+            "size": "6858277"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_cuobjdump/windows-arm64/cuda_cuobjdump-windows-arm64-13.5.76-archive.zip",
+            "sha256": "bcf7af12a7a6a89b843be164abc4c5a86833868eaac212eb0fcd418c3036a1db",
+            "md5": "500df277aae754cfea0395b3c56b75a2",
+            "size": "6326522"
+        }
+    },
+    "cuda_cupti": {
+        "name": "NVIDIA profiling tools runtime library",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cupti/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_cupti/linux-x86_64/cuda_cupti-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "3687e304bc656c7e0217caa3fa4cefd2c7f8ad11cb37132f7419ecbadba56baa",
+            "md5": "96a21d8dd2a59e51e98d6056fc27d7e8",
+            "size": "19237256"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cupti/linux-sbsa/cuda_cupti-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "a666212fcbcaaed5e1b5e6b35b3bd811f56697dfb48c561ce1e6b736a03b3a3b",
+            "md5": "f86d3c63dbc611f0c8bf5d6cb459bd31",
+            "size": "14669040"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cupti/windows-x86_64/cuda_cupti-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "0dfacffb56eb44a316f9ca30c78a7d018806e19f356f8f4940ba867cb586eea8",
+            "md5": "7793a8345c86b505ee019748d176883b",
+            "size": "18481744"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_cupti/windows-arm64/cuda_cupti-windows-arm64-13.5.76-archive.zip",
+            "sha256": "e2142609fe7be4f36e749d6ea478eb7e67758dc43f59671498f5f6c304b2e8dd",
+            "md5": "fea1393cd4fbc860c417be4ee6001b7b",
+            "size": "14989910"
+        }
+    },
+    "cuda_cuxxfilt": {
+        "name": "CUDA cuxxfilt",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cuxxfilt/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_cuxxfilt/linux-x86_64/cuda_cuxxfilt-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "38a75eb830c99a4d20624ba9af408ca45a287195ea1f109750ed0f8adee49b07",
+            "md5": "aca18d5dc51cbef8a56fd67043769c63",
+            "size": "53200"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cuxxfilt/linux-sbsa/cuda_cuxxfilt-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "dd936bfd77e237a3083dc5bd2f02a343dc4b09a58d12da622cd41cb6520b6cf6",
+            "md5": "66d0074d9699d8426797d13cff953bf2",
+            "size": "49920"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cuxxfilt/windows-x86_64/cuda_cuxxfilt-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "d285d8c6f4e7277fe8fcaf3ccc9b9a90d86a3f5a7efd54f95d7375d3fbb4482d",
+            "md5": "13f1f7abff02cad8f63f7f4d11e78ba3",
+            "size": "200457"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_cuxxfilt/windows-arm64/cuda_cuxxfilt-windows-arm64-13.5.76-archive.zip",
+            "sha256": "d360705a69ec8f217a085558415bce0c351d288dca64ad1052746013fa6920a1",
+            "md5": "78ce0ee3e33749273db6477485225a38",
+            "size": "187958"
+        }
+    },
+    "cuda_gdb": {
+        "name": "CUDA GDB",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_gdb/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_gdb/linux-x86_64/cuda_gdb-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "e5b29fa43ae47ff5b13f23b8924fca450d5848257d778517e286e0c7ffb3bd21",
+            "md5": "e55532436835733e51ee8c95112d8249",
+            "size": "103942056"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_gdb/linux-sbsa/cuda_gdb-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "3e71ff72e3fa9049201afd1d2e5a7ca8fda164bec521e85f7b219ac0f8f4ddc4",
+            "md5": "6d4cbd00ad2a5478f660f4f8ec5f2d3d",
+            "size": "100770252"
+        }
+    },
+    "cuda_nvcc": {
+        "name": "Cuda Nvcc",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvcc/LICENSE.txt",
+        "version": "13.5.79",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvcc/linux-x86_64/cuda_nvcc-linux-x86_64-13.5.79-archive.tar.xz",
+            "sha256": "76d11137cd996c32fbc81e6100625767101d6134a7f0a8d53ed6cbe8cb92b98d",
+            "md5": "49d885bbd4467ac3792d3dda0d504e7d",
+            "size": "32725332"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvcc/linux-sbsa/cuda_nvcc-linux-sbsa-13.5.79-archive.tar.xz",
+            "sha256": "604d9e5eaaa0b6e299a7a34ea7ab12ef96a13d93ad0328c4c1c40d8457a04028",
+            "md5": "408a9dcabb53d462af2153d0f6ccbcb5",
+            "size": "27893908"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvcc/windows-x86_64/cuda_nvcc-windows-x86_64-13.5.79-archive.zip",
+            "sha256": "e65a7099659847ab60ab585a476a9650de67b5a62db1c54a29e628f171073090",
+            "md5": "f3357ed40e725ebe24ab18ae1cbab558",
+            "size": "35595287"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_nvcc/windows-arm64/cuda_nvcc-windows-arm64-13.5.79-archive.zip",
+            "sha256": "60d57aa7e28401d2745e93a2e2ee2d0acda95991ff35523ce0af9a6791753371",
+            "md5": "444551f8d8cf0e7517323b31e4dcf182",
+            "size": "31858672"
+        }
+    },
+    "cuda_nvdisasm": {
+        "name": "CUDA nvdisasm",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvdisasm/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvdisasm/linux-x86_64/cuda_nvdisasm-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "109cec9ca8341cccfab4c02310bcc5dd715a7f397dd37ab8c90bbef01f01231b",
+            "md5": "9efd7bc35cfe2ed462520ad0720350a4",
+            "size": "5060396"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvdisasm/linux-sbsa/cuda_nvdisasm-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "6c080df93455076dce3394b80db27082519d7c53e8cd6c524795fb5dba83db7e",
+            "md5": "52c53f94540640b619a3274325052038",
+            "size": "4991404"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvdisasm/windows-x86_64/cuda_nvdisasm-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "2f9f13a7aaf49fd25ad6e803adce34d7adb1a938f7518b73e97d01e231f617ea",
+            "md5": "30dcd7c2792a3d8cb2ac879963fe22da",
+            "size": "5503409"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_nvdisasm/windows-arm64/cuda_nvdisasm-windows-arm64-13.5.76-archive.zip",
+            "sha256": "66c35d820163e436e42405f0dc62163815bc0ba992caa09897fbca93bfb7ae4a",
+            "md5": "af92544517ee9d19df0a7193e2a39176",
+            "size": "5438761"
+        }
+    },
+    "cuda_nvml_dev": {
+        "name": "NVIDIA NVML Development Library",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvml_dev/LICENSE.txt",
+        "version": "13.5.79",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvml_dev/linux-x86_64/cuda_nvml_dev-linux-x86_64-13.5.79-archive.tar.xz",
+            "sha256": "a96426198501cf22fb63b84a689cc6cfbd906fb6b869dfcfdab309201bb8c7df",
+            "md5": "34f7443b22086621651052c954b9da77",
+            "size": "168132"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvml_dev/linux-sbsa/cuda_nvml_dev-linux-sbsa-13.5.79-archive.tar.xz",
+            "sha256": "f503d225f3971549488e4d921ad66e17cd86bbbcae47020e54ae50ef70f8de09",
+            "md5": "f0c2f28a69ddaa6252495a8c6223416d",
+            "size": "171008"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvml_dev/windows-x86_64/cuda_nvml_dev-windows-x86_64-13.5.79-archive.zip",
+            "sha256": "e140976f60cb702418db9a878b3b1d0d89dd04ccb554e5408fe3c3f58e499381",
+            "md5": "631bf17d657e9b1cc34643b0ed05f7db",
+            "size": "204252"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_nvml_dev/windows-arm64/cuda_nvml_dev-windows-arm64-13.5.79-archive.zip",
+            "sha256": "47206d0387cdb8fdbf588a4dab7265365a117120cdacfd359fcf5e6ff20dd652",
+            "md5": "b10687923b820e589fddd8fed8331e24",
+            "size": "204218"
+        }
+    },
+    "cuda_nvprune": {
+        "name": "CUDA nvprune",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvprune/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvprune/linux-x86_64/cuda_nvprune-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "2449943a952e81266ac6ff8bedea64b6dc44446a3ef85bea54eebafc343c69e1",
+            "md5": "3f594aaf29290b4083deb32716ae54b8",
+            "size": "10913132"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvprune/linux-sbsa/cuda_nvprune-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "ed2ca27421d844a713b5cc491ac1bab53a8b18346a308551f355f7fcee3351e8",
+            "md5": "6cfb53cedbcc1d0ffd1588cc10d48899",
+            "size": "9336520"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvprune/windows-x86_64/cuda_nvprune-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "99c962562e2a3c758f591655a75c0d4d36355f326ef456be6f564df93cc0410c",
+            "md5": "f9b2e6e9ba588b8f6f989ec2b9a482ea",
+            "size": "11187241"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_nvprune/windows-arm64/cuda_nvprune-windows-arm64-13.5.76-archive.zip",
+            "sha256": "d19316798cc8f67620a58333dba737b774c45ffa6515cfa2c0044bc9f88a4e18",
+            "md5": "4ab09de031595fcbd6414c1e06e6640c",
+            "size": "9990256"
+        }
+    },
+    "cuda_nvrtc": {
+        "name": "CUDA NVRTC",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvrtc/LICENSE.txt",
+        "version": "13.5.79",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvrtc/linux-x86_64/cuda_nvrtc-linux-x86_64-13.5.79-archive.tar.xz",
+            "sha256": "cbca98465aca0b57ff78c9c0020143dea77aa49d948f889a7bc5917470e65613",
+            "md5": "8fbab949e855251035382582ce24cb2b",
+            "size": "73491688"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvrtc/linux-sbsa/cuda_nvrtc-linux-sbsa-13.5.79-archive.tar.xz",
+            "sha256": "fb994c69edaf5748103899a97ba2fe88fad80be36c379963b09d860514deca9b",
+            "md5": "e42befa0102797ed099ca7246d0317b4",
+            "size": "68844348"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvrtc/windows-x86_64/cuda_nvrtc-windows-x86_64-13.5.79-archive.zip",
+            "sha256": "0cba2291b38b84a7ef9b848ef55a31505694ad5df34391867cd5105d50c0c910",
+            "md5": "0774a5cec1fdd0fb783f9d73f2be0f0c",
+            "size": "363170893"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_nvrtc/windows-arm64/cuda_nvrtc-windows-arm64-13.5.79-archive.zip",
+            "sha256": "30fd6443caeac6cc5e826b5efe14ccdce1136528b10214c8c946bd54e33fe1ec",
+            "md5": "cfccdd8037ae7aad8e4b8e0a1116123a",
+            "size": "341604748"
+        }
+    },
+    "cuda_nvtx": {
+        "name": "NVIDIA Tools Extension",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvtx/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvtx/linux-x86_64/cuda_nvtx-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "83b443f536a90eb4ff5152c0bf2ab4dc29cb181d1566d55b8380d9b4990e38fc",
+            "md5": "c044fec3f35512f59292f624c471431a",
+            "size": "130280"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvtx/linux-sbsa/cuda_nvtx-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "58a35ba4ebadb1b9ad90436c4f7853ed8b0e616aeb8c49d9fa8722d01a816f68",
+            "md5": "7d53d65b96a21f7c92dbbd76a431f058",
+            "size": "130820"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvtx/windows-x86_64/cuda_nvtx-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "e2169e92504d1cbd5714dbbce6811cd012dcfe8e37e8ad40da3bc69044ffa694",
+            "md5": "33e5790657171db538a4d8d8657c98ae",
+            "size": "202207"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_nvtx/windows-arm64/cuda_nvtx-windows-arm64-13.5.76-archive.zip",
+            "sha256": "a6b32a2c45e09f6f54b01c6fef3f5689c0b2a619596c64833c6525b2c157195c",
+            "md5": "5213f803575eecd842b7535f3ad9304a",
+            "size": "202111"
+        }
+    },
+    "cuda_opencl": {
+        "name": "CUDA OpenCL",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_opencl/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_opencl/linux-x86_64/cuda_opencl-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "54aef3a28f8fdef72aeac127da30d1acb238649ad852e2408be1292e2d6f5718",
+            "md5": "1e92aab95880ef339e3cc68608671849",
+            "size": "98440"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_opencl/windows-x86_64/cuda_opencl-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "8880f37977176f924cedb4ce53e3f0c8bce5c3d9297246ecce7cbd55e83cb996",
+            "md5": "af4f83a0b95d500541b912813cdb95a6",
+            "size": "147177"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_opencl/windows-arm64/cuda_opencl-windows-arm64-13.5.76-archive.zip",
+            "sha256": "c697d34b59032b1168ed44a442b6a687b7560da7a9c2777fbf740516bfb4b489",
+            "md5": "59fcf8021f9c32b500d7354ead30998d",
+            "size": "141265"
+        }
+    },
+    "cuda_profiler_api": {
+        "name": "NVIDIA CUDA Profiler API",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_profiler_api/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_profiler_api/linux-x86_64/cuda_profiler_api-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "a3f464af85361933d7aabf83eb6852c5c8e5849d999b22ff72b61b50b8e03527",
+            "md5": "a7553be87c22a6d326e17fa3feee2492",
+            "size": "20884"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_profiler_api/linux-sbsa/cuda_profiler_api-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "ae4a1508b5910e0f5be24b545d4302105d9db15d0a8e848a666efd6e448bd3c2",
+            "md5": "7400fdbc787569f037560ca42b6b2f47",
+            "size": "20892"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_profiler_api/windows-x86_64/cuda_profiler_api-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "c7eeb37aa10774bc47806fc9f269e3791bda0c633d8698d0c802e423ac40c87e",
+            "md5": "a59945819dd3328221b838392016a476",
+            "size": "26348"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_profiler_api/windows-arm64/cuda_profiler_api-windows-arm64-13.5.76-archive.zip",
+            "sha256": "8dfbd3c266ee65b33cb02efb02b52ae24bc9be4715a281aaf6edca7f63601470",
+            "md5": "728ddc9cb77b024b445d90198e9cbbe4",
+            "size": "26338"
+        }
+    },
+    "cuda_sandbox_dev": {
+        "name": "CUDA nvsandboxutils Headers",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_sandbox_dev/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_sandbox_dev/linux-x86_64/cuda_sandbox_dev-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "6e91de177a63a1eb06b196da92c2290a4e3c888007036473bf536f361ee9418b",
+            "md5": "459838e5d9576fafab584f61bdd7c4da",
+            "size": "34000"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_sandbox_dev/linux-sbsa/cuda_sandbox_dev-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "d7fe9491727336fc3a5b1ad8be3a1dcb31a9070fb367dd120e2efa8b6dc7e1bb",
+            "md5": "230d4a1f0ef110bd1017663a7779717a",
+            "size": "34664"
+        }
+    },
+    "cuda_sanitizer_api": {
+        "name": "CUDA Compute Sanitizer API",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_sanitizer_api/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "cuda_sanitizer_api/linux-x86_64/cuda_sanitizer_api-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "4309177d99a9a925e7b759a2f17b965e701c44c249f2a48b3bdebac416f143b1",
+            "md5": "6674af9a6485b7b7b3f9ba81d56301a4",
+            "size": "10963736"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_sanitizer_api/linux-sbsa/cuda_sanitizer_api-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "ec739f33663bad96bb8d5cdf2c2473b32ffb2ab314b7b440fcdc09d33f9609c8",
+            "md5": "686a25154c4834e9443221ae3879bf90",
+            "size": "7714592"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_sanitizer_api/windows-x86_64/cuda_sanitizer_api-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "6736a055d22dbfd5df6f922443e8f037fa01fe9929730ecff103ab3b6f6c3f4f",
+            "md5": "26e1ae8bc523f3f8b5e218c0db80a868",
+            "size": "11710980"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_sanitizer_api/windows-arm64/cuda_sanitizer_api-windows-arm64-13.5.76-archive.zip",
+            "sha256": "ba62c65e4a95d2b0f1f4d9f79e18ba365c3a8fe4dbbfbd9e65d1bcd042e9b94b",
+            "md5": "a8ae3ad8ae471d9396a851c1f38a280d",
+            "size": "9819462"
+        }
+    },
+    "cuda_tileiras": {
+        "name": "CUDA TileIR Assembler",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_tileiras/LICENSE.txt",
+        "version": "13.5.79",
+        "linux-x86_64": {
+            "relative_path": "cuda_tileiras/linux-x86_64/cuda_tileiras-linux-x86_64-13.5.79-archive.tar.xz",
+            "sha256": "77d8f5ce84e8845d3156238856e890e2aad3f3585ee8be96be0a8409c5633c43",
+            "md5": "5ed6adb6f55ee2e99f019770034133c1",
+            "size": "29398292"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_tileiras/linux-sbsa/cuda_tileiras-linux-sbsa-13.5.79-archive.tar.xz",
+            "sha256": "966f6c8215ec4b0c2a13838c924355a4d88ae4d850e63ed7340e14db89d0ad18",
+            "md5": "1a64db0cfffd74fafdc718a525806b80",
+            "size": "26629384"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_tileiras/windows-x86_64/cuda_tileiras-windows-x86_64-13.5.79-archive.zip",
+            "sha256": "a04e9c86c3553f89b2d54f93dabd4c1862386f9aef709dc6ddfc8b627cdec38f",
+            "md5": "fa5104ed73413cc77784f273d9fd824d",
+            "size": "36482744"
+        },
+        "windows-arm64": {
+            "relative_path": "cuda_tileiras/windows-arm64/cuda_tileiras-windows-arm64-13.5.79-archive.zip",
+            "sha256": "f9be34e21fd337bde6f2e03727b8f2024786247845b2daec2648294979e97024",
+            "md5": "d473b54c6829a87d92d3867431a384e9",
+            "size": "30851788"
+        }
+    },
+    "libcublas": {
+        "name": "CUDA cuBLAS",
+        "license": "CUDA Toolkit",
+        "license_path": "libcublas/LICENSE.txt",
+        "version": "13.11.0.59",
+        "linux-x86_64": {
+            "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-13.11.0.59-archive.tar.xz",
+            "sha256": "ac479efa183ae2e7913b4fe13299ad5c093613b525f88e55433d9c7ffda04ed1",
+            "md5": "b89f6dfe5db32c1fd4717333e6b1df47",
+            "size": "803143824"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-13.11.0.59-archive.tar.xz",
+            "sha256": "098ae392605094a4eefef012fe39b1dabdb8df9e92639e1d997c946d6f1b3d20",
+            "md5": "7a3d42d6dd567cdcd892a272765220ea",
+            "size": "1025022508"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcublas/windows-x86_64/libcublas-windows-x86_64-13.11.0.59-archive.zip",
+            "sha256": "4519f1f5e6db7659b2b586cdfbdffa27a1f67366b47f62adbf31a41b8c088ee8",
+            "md5": "589f86c59a1a94e693dc29e1816b3d50",
+            "size": "382834265"
+        },
+        "windows-arm64": {
+            "relative_path": "libcublas/windows-arm64/libcublas-windows-arm64-13.11.0.59-archive.zip",
+            "sha256": "a5ecda39bcd7b39cf376cf4c7fce69582c5fc0196c2edd9be3c2243d8cd42f45",
+            "md5": "4649bd240bb9b6b6c9a5f645b048e062",
+            "size": "221069119"
+        }
+    },
+    "libcudla": {
+        "name": "cuDLA",
+        "license": "CUDA Toolkit",
+        "license_path": "libcudla/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-sbsa": {
+            "relative_path": "libcudla/linux-sbsa/libcudla-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "d10513832b05a686e949ebccabab9f0f5082668cd1cd7f0619732a2862d402c4",
+            "md5": "2be105877e40e2386413ae989be46f82",
+            "size": "44172"
+        },
+        "windows-arm64": {
+            "relative_path": "libcudla/windows-arm64/libcudla-windows-arm64-13.5.76-archive.zip",
+            "sha256": "1c35696e49156463b0e68aea5963d9391835fde957af124c567fab16104ced8e",
+            "md5": "1b6bd046e908021c7b221a1124392264",
+            "size": "93871"
+        }
+    },
+    "libcufft": {
+        "name": "CUDA cuFFT",
+        "license": "CUDA Toolkit",
+        "license_path": "libcufft/LICENSE.txt",
+        "version": "12.5.0.65",
+        "linux-x86_64": {
+            "relative_path": "libcufft/linux-x86_64/libcufft-linux-x86_64-12.5.0.65-archive.tar.xz",
+            "sha256": "62ae0032784ab7f9288269ad6816952660c1ebd4374191df7286e0d20277efa4",
+            "md5": "284e9c31ff0db1a5bd377dfb3bc04450",
+            "size": "253270120"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcufft/linux-sbsa/libcufft-linux-sbsa-12.5.0.65-archive.tar.xz",
+            "sha256": "c04fe9d3b8f69e350c8312f49ddf113e256420a0c21ceb42bb31217d45b8a905",
+            "md5": "2e067b9a33a14b7b6b446f9343020cf4",
+            "size": "253284780"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcufft/windows-x86_64/libcufft-windows-x86_64-12.5.0.65-archive.zip",
+            "sha256": "473c90ed27ae6602731632e68074c5ed46c45bdc714fb8636686d0385e69f5f9",
+            "md5": "16807c084def36532b31f331f4e70b7a",
+            "size": "165616549"
+        },
+        "windows-arm64": {
+            "relative_path": "libcufft/windows-arm64/libcufft-windows-arm64-12.5.0.65-archive.zip",
+            "sha256": "e18818ee10d35569611db754046684cad79e90aa324e4ab4388df66962299a32",
+            "md5": "c3e059b3994d25e486a61bd990846fe0",
+            "size": "165396180"
+        }
+    },
+    "libcufile": {
+        "name": "CUDA cuFile",
+        "license": "CUDA Toolkit",
+        "license_path": "libcufile/LICENSE.txt",
+        "version": "1.20.1.14",
+        "linux-x86_64": {
+            "relative_path": "libcufile/linux-x86_64/libcufile-linux-x86_64-1.20.1.14-archive.tar.xz",
+            "sha256": "1b31050899244be65d4ef013a72948ebf9ac657862333c4b69c2f162f9af9996",
+            "md5": "d27131c142de92bf2c416deda9e2b94f",
+            "size": "44656504"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcufile/linux-sbsa/libcufile-linux-sbsa-1.20.1.14-archive.tar.xz",
+            "sha256": "2175af7b173cce5d2a70282b8da1b59eebc3a32687cb722d2a634795a8da3626",
+            "md5": "c71a094435180d0e3a74ae85e89cb2f3",
+            "size": "44191912"
+        }
+    },
+    "libcuobjclient": {
+        "name": "CUDA cuObject Client",
+        "license": "CUDA Toolkit",
+        "license_path": "libcuobjclient/LICENSE.txt",
+        "version": "1.4.0.109",
+        "linux-x86_64": {
+            "relative_path": "libcuobjclient/linux-x86_64/libcuobjclient-linux-x86_64-1.4.0.109-archive.tar.xz",
+            "sha256": "9b63e6c4460fc09de666d724726ced00335fe3fbca31fb91f4691091acd95422",
+            "md5": "0d3edf2e11aa79b9588717a6a8248b36",
+            "size": "85096"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcuobjclient/linux-sbsa/libcuobjclient-linux-sbsa-1.4.0.109-archive.tar.xz",
+            "sha256": "d2969b00bc5d9f90fbcda6d2d4959aadd67b4cd13ea09749d619df50eda1e200",
+            "md5": "912876c9e58439d17e79be0aea981b87",
+            "size": "81808"
+        }
+    },
+    "libcurand": {
+        "name": "NVIDIA cuRAND library",
+        "license": "CUDA Toolkit",
+        "license_path": "libcurand/LICENSE.txt",
+        "version": "10.4.5.76",
+        "linux-x86_64": {
+            "relative_path": "libcurand/linux-x86_64/libcurand-linux-x86_64-10.4.5.76-archive.tar.xz",
+            "sha256": "a0032471a9f3ea7b8c04b29c4666fb0e6c4139198334c5ba15943a86806d15cc",
+            "md5": "1209e66c1362d803995d3b9ca38c5ea4",
+            "size": "85250136"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcurand/linux-sbsa/libcurand-linux-sbsa-10.4.5.76-archive.tar.xz",
+            "sha256": "1a06c1aee1ea6421698917274337a2819eb61c567cf646088464891bea3e872b",
+            "md5": "79c01e1debe7fa15f36403221eccaaaf",
+            "size": "85535020"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcurand/windows-x86_64/libcurand-windows-x86_64-10.4.5.76-archive.zip",
+            "sha256": "6c5bc46f237bc05386e620c6db850ddf6abc01e53fe4a8a381508401e1fd3284",
+            "md5": "2a651b046c2d1a207815444d32c740c3",
+            "size": "77155098"
+        },
+        "windows-arm64": {
+            "relative_path": "libcurand/windows-arm64/libcurand-windows-arm64-10.4.5.76-archive.zip",
+            "sha256": "1501e50d9a355b6cfc2189be39ba82f028e1dde438507f948b80866563cb70f2",
+            "md5": "2cb92facf071c03b04910ce0d94856b8",
+            "size": "77112810"
+        }
+    },
+    "libcusolver": {
+        "name": "CUDA cuSOLVER",
+        "license": "CUDA Toolkit",
+        "license_path": "libcusolver/LICENSE.txt",
+        "version": "12.4.2.4",
+        "linux-x86_64": {
+            "relative_path": "libcusolver/linux-x86_64/libcusolver-linux-x86_64-12.4.2.4-archive.tar.xz",
+            "sha256": "6d082851398f05b23c79f40eb43135e23e2bc324ccd9751d9880108294af7623",
+            "md5": "c4225915736e0bd608e36ee6c7593cf6",
+            "size": "405650080"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcusolver/linux-sbsa/libcusolver-linux-sbsa-12.4.2.4-archive.tar.xz",
+            "sha256": "973e0a1bbfec60d8d9b3baacdb1ced037591dc308622242de04f201fd32486fd",
+            "md5": "c1130e2d69882d3cd07501d121196600",
+            "size": "453943132"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcusolver/windows-x86_64/libcusolver-windows-x86_64-12.4.2.4-archive.zip",
+            "sha256": "9c0b22ab5dc3ab37162267a637ceb27b9664840e297d7994c2d0365ebd2d1ae3",
+            "md5": "c97a36e8117caa27999cc8f1be95c198",
+            "size": "270774851"
+        },
+        "windows-arm64": {
+            "relative_path": "libcusolver/windows-arm64/libcusolver-windows-arm64-12.4.2.4-archive.zip",
+            "sha256": "c629e80c58556666d0fdaf2e5fbc762755353dd3a2c49387eb57508819328b23",
+            "md5": "1d270191dfba2e5b882a26921ffc8914",
+            "size": "269777381"
+        }
+    },
+    "libcusparse": {
+        "name": "NVIDIA cuSPARSE library",
+        "license": "CUDA Toolkit",
+        "license_path": "libcusparse/LICENSE.txt",
+        "version": "12.9.8.2",
+        "linux-x86_64": {
+            "relative_path": "libcusparse/linux-x86_64/libcusparse-linux-x86_64-12.9.8.2-archive.tar.xz",
+            "sha256": "fca039044840c759a22aa4b29dc8dcf090d32f626cfc4afdd2454b2d0d43fe9d",
+            "md5": "80872ec53831336abb610773fecd365c",
+            "size": "224601392"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcusparse/linux-sbsa/libcusparse-linux-sbsa-12.9.8.2-archive.tar.xz",
+            "sha256": "3cbba11987d05c3ba9fed2d1d924a1e6c4ff5de4ae6228a331f4c2ce1af565a4",
+            "md5": "157afa92dc1f630f0b5e48ce2487a1bf",
+            "size": "247546104"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcusparse/windows-x86_64/libcusparse-windows-x86_64-12.9.8.2-archive.zip",
+            "sha256": "1ddb0a8e2ed990f5e23efff70f780f04a1da833c3db5d276092ce7a5b70860c3",
+            "md5": "dc07bf1bb5a7fa3172255992ac14978f",
+            "size": "126772772"
+        },
+        "windows-arm64": {
+            "relative_path": "libcusparse/windows-arm64/libcusparse-windows-arm64-12.9.8.2-archive.zip",
+            "sha256": "3ea244f72f2b12e5a91eae923c418869b2f37f418ab9404c91fb3443389aa411",
+            "md5": "a218b68083c1eadc3c6e72654a636bee",
+            "size": "126257642"
+        }
+    },
+    "libnpp": {
+        "name": "CUDA NPP",
+        "license": "CUDA Toolkit",
+        "license_path": "libnpp/LICENSE.txt",
+        "version": "13.3.0.6",
+        "linux-x86_64": {
+            "relative_path": "libnpp/linux-x86_64/libnpp-linux-x86_64-13.3.0.6-archive.tar.xz",
+            "sha256": "a9b1418ac1fcabaa8b7baa613b9dc2b788e140d55b3cff5d8ac57d5bbfe8cfb3",
+            "md5": "240b29472f00781ecad8a78582436d63",
+            "size": "551911992"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnpp/linux-sbsa/libnpp-linux-sbsa-13.3.0.6-archive.tar.xz",
+            "sha256": "f830e440a4a419277112048e23dac4c9644ba52b023d6138da9a61a85986ecde",
+            "md5": "a4672346365a5a729598541e2846e030",
+            "size": "360336152"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnpp/windows-x86_64/libnpp-windows-x86_64-13.3.0.6-archive.zip",
+            "sha256": "aa1ef831135c98d2c3f643788f8cff7441baae7075fb8b2127f836dcd4819865",
+            "md5": "f0389df971f059d2a468054a3a5e408c",
+            "size": "453067210"
+        },
+        "windows-arm64": {
+            "relative_path": "libnpp/windows-arm64/libnpp-windows-arm64-13.3.0.6-archive.zip",
+            "sha256": "6005f4ed0ddd8a3f1560c32565931ce9a85613aae5249f04e49bffc133164069",
+            "md5": "2b7c9914307140cbf5a96bed61a241a8",
+            "size": "451906522"
+        }
+    },
+    "libnvfatbin": {
+        "name": "NVIDIA fatbin library",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvfatbin/LICENSE.txt",
+        "version": "13.5.76",
+        "linux-x86_64": {
+            "relative_path": "libnvfatbin/linux-x86_64/libnvfatbin-linux-x86_64-13.5.76-archive.tar.xz",
+            "sha256": "3ee2a787f29ddd2c3b6097144e7e83b9126ca2fd1e6f7ff051cac5a9cb5a0741",
+            "md5": "09cd73c3f690cc55cfeaa17c46465a9f",
+            "size": "479368"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvfatbin/linux-sbsa/libnvfatbin-linux-sbsa-13.5.76-archive.tar.xz",
+            "sha256": "81b92f3dab2923c46db9f2146de8c8a08e84252ce2a5c922d1847be7357c6e8f",
+            "md5": "c796b59e03b727294d72657b8162ab85",
+            "size": "455424"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvfatbin/windows-x86_64/libnvfatbin-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "f6299d84b0a03c75a3de565e232969948d12e61e66a6da2a5619531815ddc43d",
+            "md5": "2d64b08557d0bad80e77bb3d2ac08be4",
+            "size": "2330146"
+        },
+        "windows-arm64": {
+            "relative_path": "libnvfatbin/windows-arm64/libnvfatbin-windows-arm64-13.5.76-archive.zip",
+            "sha256": "8d1d5f313eb26d905ea456b947fd11096a1fcc5004f51b3ea314fdc3bff01f6d",
+            "md5": "49295d6feecfc1d55752b326ff37fe1a",
+            "size": "2346042"
+        }
+    },
+    "libnvjitlink": {
+        "name": "NVIDIA compiler library for JIT LTO functionality",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvjitlink/LICENSE.txt",
+        "version": "13.5.79",
+        "linux-x86_64": {
+            "relative_path": "libnvjitlink/linux-x86_64/libnvjitlink-linux-x86_64-13.5.79-archive.tar.xz",
+            "sha256": "a1e42017fcf530e351613c1a736e0e439685dd0dfb5731e19882cf428640d3f0",
+            "md5": "9efb5e50adb212445dfb25892a5783ee",
+            "size": "62798056"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvjitlink/linux-sbsa/libnvjitlink-linux-sbsa-13.5.79-archive.tar.xz",
+            "sha256": "b579a1ffe53b7d948d5466789dd871f57085aec985c5af04e65710e379e865f9",
+            "md5": "a516aab272fc727041c30373fa6d35a9",
+            "size": "58635796"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvjitlink/windows-x86_64/libnvjitlink-windows-x86_64-13.5.79-archive.zip",
+            "sha256": "2a729f00bcee33e10ed0951d27a1d3da93fab573d3b4a292f8b8fed9628546e2",
+            "md5": "a1abbb6fa647561e0f98078c0969e3c6",
+            "size": "317746389"
+        },
+        "windows-arm64": {
+            "relative_path": "libnvjitlink/windows-arm64/libnvjitlink-windows-arm64-13.5.79-archive.zip",
+            "sha256": "5de05cb5636f0b524b504bfdc422435c87575364582fa350c8d616327cc74b8d",
+            "md5": "530188cd1b4e6c95b7b21246c3abe0ac",
+            "size": "298944474"
+        }
+    },
+    "libnvjpeg": {
+        "name": "CUDA nvJPEG",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvjpeg/LICENSE.txt",
+        "version": "13.3.3.94",
+        "linux-x86_64": {
+            "relative_path": "libnvjpeg/linux-x86_64/libnvjpeg-linux-x86_64-13.3.3.94-archive.tar.xz",
+            "sha256": "88277e2bfbb3ef1e58c841c376d395bae62d33037053a524a7d3a8914a71d6e7",
+            "md5": "83967f3c83d721f7727463ab3b2d5647",
+            "size": "4193060"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvjpeg/linux-sbsa/libnvjpeg-linux-sbsa-13.3.3.94-archive.tar.xz",
+            "sha256": "7a8508d96257a3e4ce4c35a815137c2865f087397196b51d0d8cf49627115204",
+            "md5": "d1b4f0b0b2296b70157fcf61035c41ad",
+            "size": "4366068"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvjpeg/windows-x86_64/libnvjpeg-windows-x86_64-13.3.3.94-archive.zip",
+            "sha256": "425af407073779ba54c30fcd38cc83893da3defe3a5972982647d966aedd9092",
+            "md5": "4073c2650bdffeaca7fb9ddf6678222e",
+            "size": "3706327"
+        },
+        "windows-arm64": {
+            "relative_path": "libnvjpeg/windows-arm64/libnvjpeg-windows-arm64-13.3.3.94-archive.zip",
+            "sha256": "bf81563684087b493c09325eb128161537286ac8e2f7f8812f66e516afd37819",
+            "md5": "a01a42d6c94b070cab1c2c9464125e00",
+            "size": "3708964"
+        }
+    },
+    "libnvptxcompiler": {
+        "name": "CUDA nvPTXCompiler",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvptxcompiler/LICENSE.txt",
+        "version": "13.5.79",
+        "linux-x86_64": {
+            "relative_path": "libnvptxcompiler/linux-x86_64/libnvptxcompiler-linux-x86_64-13.5.79-archive.tar.xz",
+            "sha256": "26eb91b5145dcad044a05f37601cc7a1bc4c5d671a188f08a0d20d9c7146d619",
+            "md5": "86a0d2d3cfe5b4fb9cb6a0134aecc97e",
+            "size": "13677488"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvptxcompiler/linux-sbsa/libnvptxcompiler-linux-sbsa-13.5.79-archive.tar.xz",
+            "sha256": "2802c16ad6f4d4ad5e701dfefca065bac10af4341cadcb22482be2bcfc237cec",
+            "md5": "46f918e12a1b231c3252b1b703acb648",
+            "size": "13797348"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvptxcompiler/windows-x86_64/libnvptxcompiler-windows-x86_64-13.5.79-archive.zip",
+            "sha256": "f02f18111ab51bfa08bc93dfcc660989ad58dc7543a34601c45635e410f54498",
+            "md5": "82ca19819d49542bde6acc3ef61a4ccb",
+            "size": "48374044"
+        },
+        "windows-arm64": {
+            "relative_path": "libnvptxcompiler/windows-arm64/libnvptxcompiler-windows-arm64-13.5.79-archive.zip",
+            "sha256": "b29c266caea2c327aef6d0353c73f7a6af89dcdfd20f1ce0ee19f5e9fe49e229",
+            "md5": "cde291032a5d244aa1682c78acca8ac3",
+            "size": "45088227"
+        }
+    },
+    "libnvvm": {
+        "name": "CUDA NVVM",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvvm/LICENSE.txt",
+        "version": "13.5.79",
+        "linux-x86_64": {
+            "relative_path": "libnvvm/linux-x86_64/libnvvm-linux-x86_64-13.5.79-archive.tar.xz",
+            "sha256": "00f710d7596767458b8fb40ed184d7649ec6861e88666cd96288b5daa46ec130",
+            "md5": "c1ef4f7b98dfd0b72305fb1d7344b8c0",
+            "size": "52087804"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvvm/linux-sbsa/libnvvm-linux-sbsa-13.5.79-archive.tar.xz",
+            "sha256": "57c0e48c681259a15d28dbb9c7693e5ffa119f3e19db1eb590f1a9c2e2bf0fac",
+            "md5": "4aa2ebfa957fb9674abff62739312d81",
+            "size": "46114680"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvvm/windows-x86_64/libnvvm-windows-x86_64-13.5.79-archive.zip",
+            "sha256": "b2181535fdbcb91887c3aa12db7d4decbc851b0d0d400b83994dc5dc036fc74b",
+            "md5": "0a544d6509dd5d6d78d08c115c06b584",
+            "size": "65848939"
+        },
+        "windows-arm64": {
+            "relative_path": "libnvvm/windows-arm64/libnvvm-windows-arm64-13.5.79-archive.zip",
+            "sha256": "f7bb1f00e28f358cbd4ba72d3acae15c1353fce8ff34211d0be79c41d41af885",
+            "md5": "9b63303843bcd4ec2c9bf4745b088281",
+            "size": "58373264"
+        }
+    },
+    "nsight_compute": {
+        "name": "Nsight Compute",
+        "license": "NVIDIA SLA",
+        "license_path": "nsight_compute/LICENSE.txt",
+        "version": "2026.4.1.3",
+        "linux-x86_64": {
+            "relative_path": "nsight_compute/linux-x86_64/nsight_compute-linux-x86_64-2026.4.1.3-archive.tar.xz",
+            "sha256": "c8edfe9be8d66216c8282f9919b792baedd8f2714b0b0dc3c4c7e86abda43415",
+            "md5": "cf7e355dddd983d6206df3bcecfadb50",
+            "size": "409960788"
+        },
+        "linux-sbsa": {
+            "relative_path": "nsight_compute/linux-sbsa/nsight_compute-linux-sbsa-2026.4.1.3-archive.tar.xz",
+            "sha256": "b62f417c39cbe26bf46d607a0bf779bd3ae632272dce7513ce2c8a045368c5b3",
+            "md5": "d9600ad7e3f212a3312a4b0cc65a5dc4",
+            "size": "210256084"
+        },
+        "windows-x86_64": {
+            "relative_path": "nsight_compute/windows-x86_64/nsight_compute-windows-x86_64-2026.4.1.3-archive.zip",
+            "sha256": "45b9f41e4c5875c976a9ced233720f4ca489ffc8d497087ca17375fdae31b372",
+            "md5": "36f724f49d531c53be1ad8cf7da447fb",
+            "size": "504854344"
+        },
+        "windows-arm64": {
+            "relative_path": "nsight_compute/windows-arm64/nsight_compute-windows-arm64-2026.4.1.3-archive.zip",
+            "sha256": "ed08fa46301755578316a085858fc7e638e79802563dc9dc34bea73ff38abf6d",
+            "md5": "1a3a53ad066a56c1b5f035de76a22aba",
+            "size": "469862173"
+        }
+    },
+    "nsight_systems": {
+        "name": "Nsight Systems",
+        "license": "NVIDIA SLA",
+        "license_path": "nsight_systems/LICENSE.txt",
+        "version": "2026.5.2.448",
+        "linux-x86_64": {
+            "relative_path": "nsight_systems/linux-x86_64/nsight_systems-linux-x86_64-2026.5.2.448-archive.tar.xz",
+            "sha256": "d221b4f499ba34c0747a3e5ea87cb2c1b5ce777b0a686f2b18e053a9331abb0b",
+            "md5": "aa11b7690ffe2c71202087cda71f1a64",
+            "size": "1215022332"
+        },
+        "linux-sbsa": {
+            "relative_path": "nsight_systems/linux-sbsa/nsight_systems-linux-sbsa-2026.5.2.448-archive.tar.xz",
+            "sha256": "2f26283afeab4300fc369d8170615d9630d7779dbd941585e109904c998cb501",
+            "md5": "2f47ec2d5e787905beabd00fdb4136a9",
+            "size": "1196966456"
+        },
+        "windows-x86_64": {
+            "relative_path": "nsight_systems/windows-x86_64/nsight_systems-windows-x86_64-2026.5.2.448-archive.zip",
+            "sha256": "c1d6a06dc84b0e31e502a707a34f970970089f1c08b4ee77e9371ab3d09eff7d",
+            "md5": "3efa4041fe288410e6047385a7a29231",
+            "size": "671551335"
+        },
+        "windows-arm64": {
+            "relative_path": "nsight_systems/windows-arm64/nsight_systems-windows-arm64-2026.5.2.448-archive.zip",
+            "sha256": "a94c56b3f10bf925557fe4fb9e3871f66de2777a63b48dd6beaf000cce81b50c",
+            "md5": "a64f0fcd62e6e0f587b1a37ee0fcf9be",
+            "size": "671536219"
+        }
+    },
+    "nsight_vse": {
+        "name": "Nsight Visual Studio Edition (VSE)",
+        "license": "NVIDIA SLA",
+        "license_path": "nsight_vse/LICENSE.txt",
+        "version": "2026.4.0.26265",
+        "windows-x86_64": {
+            "relative_path": "nsight_vse/windows-x86_64/nsight_vse-windows-x86_64-2026.4.0.26265-archive.zip",
+            "sha256": "dca13b99df537391b595882de6b02d2f89e01632bab7ea8e6cae7abfd1bde52c",
+            "md5": "0a60ac981a30e38f91df5084bf458658",
+            "size": "83630939"
+        },
+        "windows-arm64": {
+            "relative_path": "nsight_vse/windows-arm64/nsight_vse-windows-arm64-2026.4.0.26265-archive.zip",
+            "sha256": "6ab69b9f228ff34c2b062c06597d036813002dd4d6a231072783823df209a0a2",
+            "md5": "951481c4e5ead3807751c97ad4a144b7",
+            "size": "78885102"
+        }
+    },
+    "visual_studio_integration": {
+        "name": "CUDA Visual Studio Integration",
+        "license": "CUDA Toolkit",
+        "license_path": "visual_studio_integration/LICENSE.txt",
+        "version": "13.5.76",
+        "windows-x86_64": {
+            "relative_path": "visual_studio_integration/windows-x86_64/visual_studio_integration-windows-x86_64-13.5.76-archive.zip",
+            "sha256": "aeef6b15e6565ba197a96b949f5398ccce8525d572e69e3fbe071686a8be1f67",
+            "md5": "4d186eb3aa7367abb44bfe3a3484ccc5",
+            "size": "894984"
+        },
+        "windows-arm64": {
+            "relative_path": "visual_studio_integration/windows-arm64/visual_studio_integration-windows-arm64-13.5.76-archive.zip",
+            "sha256": "7569cb41189245d39889a5cc1581c88a26f28382d3fdee7cce34748dcb60f0a2",
+            "md5": "bcb9fabf2391f5ef38e2913e4cde1435",
+            "size": "893746"
+        }
+    }
+}
\ No newline at end of file
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 6f2aae78fc4b..23b484a23a99 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -37,8 +37,8 @@ let
   #   (pre-Thor Jetson) builds, so those use CUDA's. As of writing:
   #   - CUDA 12.8 (cuBLAS 12.8.5.5), 12.9 (12.9.2.10), 13.0 (13.1.1.3), 13.2 (13.4.1.3), 13.3 (13.6.0.2), and 13.4
   #     (13.8.0.4): standalone 12.8.5.7, 12.9.3.13, 13.1.2.11, 13.4.3.11, 13.6.3.23, and 13.8.2.12.
-  #   - CUDA 13.5 (13.10.0.20): standalone 13.10.1.6.
-  #   - CUDA 12.6 and 13.1: no newer standalone release (13.2.2.2 is the same as CUDA 13.1's).
+  #   - CUDA 12.6, 13.1, and 13.5: no newer standalone release (13.2.2.2 is the same as CUDA 13.1's, and CUDA 13.5
+  #     Update 1 ships 13.11.0.59).
   # - cublasdx (MathDx): 25.06.1 is the last release for CUDA 12, and 26.x requires CUDA 13.
   # - cudnn:
   #   - NVIDIA dropped linux-aarch64 (pre-Thor Jetson) support for CUDA 12 after 9.20.0, so we keep 9.20.0 for Jetson with
@@ -223,10 +223,9 @@ let
   };
 
   cudaPackages_13_5 = mkCudaPackages {
-    cublas = "13.10.1";
     cublasdx = "26.10.0";
     cublasmp = "0.11.0";
-    cuda = "13.5.0";
+    cuda = "13.5.1";
     cudnn = "9.28.1";
     cudss = "1.0.0";
     cuquantum = "26.11.0";
