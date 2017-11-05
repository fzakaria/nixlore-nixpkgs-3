From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.3.0 -> 3.3.1
Date: Sun, 05 Nov 2017 21:57:26 +0000
Message-ID: <30946.r74295341@nixpkgs.nixlore.dev>
In-Reply-To: <30946@nixpkgs.nixlore.dev>
References: <30946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30946#pullrequestreview-74295341
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This update breaks the compilation of `pythonPackages.opencv3` and `python3Packages.opencv3`:

```
make[2]: *** No rule to make target 'modules/dnn/attr_value.pb.cc', needed by 'modules/python2/pyopencv_generated_include.h'.  Stop.
make[1]: *** [CMakeFiles/Makefile2:7085: modules/python2/CMakeFiles/gen_opencv_python2.dir/all] Error 2
```

```
make[2]: *** No rule to make target 'modules/dnn/attr_value.pb.cc', needed by 'modules/python3/pyopencv_generated_include.h'.  Stop.
make[1]: *** [CMakeFiles/Makefile2:7031: modules/python3/CMakeFiles/gen_opencv_python3.dir/all] Error 2
```
