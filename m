From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot import opencv python module
Date: Sat, 06 Jul 2019 08:18:54 +0000
Message-ID: <64363.c508907372@nixpkgs.nixlore.dev>
In-Reply-To: <64363@nixpkgs.nixlore.dev>
References: <64363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64363#issuecomment-508907372
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with 2.4.13.7 the following files have Python 2 syntax. Is OpenCV 2 even supposed to work with Python 3?

```
/nix/store/69s3k8kz5q51h5f2w575pxirm3ijs2kd-source/modules/python/CMakeLists.txt:execute_process(COMMAND ${PYTHON_EXECUTABLE} -c "import distutils.sysconfig; print distutils.sysconfig.get_config_var('SO')"
/nix/store/69s3k8kz5q51h5f2w575pxirm3ijs2kd-source/cmake/OpenCVDetectPython.cmake:      execute_process(COMMAND ${PYTHON_EXECUTABLE} -c "from distutils.sysconfig import *; print get_python_lib()"
/nix/store/69s3k8kz5q51h5f2w575pxirm3ijs2kd-source/cmake/OpenCVDetectPython.cmake:        execute_process(COMMAND ${PYTHON_EXECUTABLE} -c "import os; os.environ['DISTUTILS_USE_SDK']='1'; import numpy.distutils; print numpy.distutils.misc_util.get_numpy_include_dirs()[0]"
```
