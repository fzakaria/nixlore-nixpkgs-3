From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage does not work with sandbox for projects with external dependencies
Date: Sat, 25 May 2019 23:59:10 +0000
Message-ID: <61760.c495956805@nixpkgs.nixlore.dev>
In-Reply-To: <61760@nixpkgs.nixlore.dev>
References: <61760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61760#issuecomment-495956805
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, thank you for insight. There are indeed differences in 3 of the generated files. Some checksum differences in a few of the marker files and this:

```
--- /nix/store/arsb1i1q5fy06gj6lm67276yfkkg0w7j-libtensorflow-1.12.0-deps/local_config_cuda/crosstool/windows/msvc_wrapper_for_nvcc.py	1970-01-01 03:00:01.000000000 +0300
+++ /tmp/msvc_wrapper_for_nvcc.py	2019-05-26 02:50:24.682900298 +0300
@@ -35,7 +35,7 @@
 
 NVCC_PATH = '/nix/store/59m016kxvv9dvh4mglcmcd3fwkiv5mpx-cudatoolkit-9.0.176.4/bin/nvcc'
 NVCC_VERSION = '9.0'
-NVCC_TEMP_DIR = "/build\\nvcc_inter_files_tmp_dir"
+NVCC_TEMP_DIR = "/tmp/nix-build-libtensorflow-1.12.0-deps.drv-0\\nvcc_inter_files_tmp_dir"
 supported_cuda_compute_capabilities = [ "3.7", "5.2", "6.1", "7.0" ]
 
 def Log(s):
```

I think I’ll figure things out by myself a this point, thanks for the assistance!
