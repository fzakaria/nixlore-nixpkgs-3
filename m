From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: build shared libraries
Date: Mon, 10 Feb 2020 08:35:34 +0000
Message-ID: <79660.c584011395@nixpkgs.nixlore.dev>
In-Reply-To: <79660@nixpkgs.nixlore.dev>
References: <79660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79660#issuecomment-584011395
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `staging-next` cffec212dcd2f6999191359778b13ede28fffa68:
```
CMake Error at /nix/store/hl0wvz7gvh1c05zc0a7nn2c1cmk9bxpw-aws-checksums-0.1.5/lib/aws-checksums/cmake/aws-checksums-config.cmake:2 (include):
  include could not find load file:

    /nix/store/hl0wvz7gvh1c05zc0a7nn2c1cmk9bxpw-aws-checksums-0.1.5/lib/aws-checksums/cmake/shared/aws-checksums-targets.cmake
Call Stack (most recent call first):
  /nix/store/7akhja8x44zxxd3fkydxsa5m78whw2ff-cmake-3.16.3/share/cmake-3.16/Modules/CMakeFindDependencyMacro.cmake:47 (find_package)
  /nix/store/9s7a9hgpcmypqpzdinqqd51s3jpxq7ar-aws-c-event-stream-0.1.1/lib/aws-c-event-stream/cmake/aws-c-event-stream-config.cmake:3 (find_dependency)
  aws-cpp-sdk-core/CMakeLists.txt:468 (find_package)


-- Looking for include file pulse/simple.h
-- Looking for include file pulse/simple.h - not found
CMake Warning at aws-cpp-sdk-text-to-speech/CMakeLists.txt:31 (message):
  We've detected that you are building on linux, but the header files for
  pulseaudio are not available.  If you are providing your own audio
  implementation or you will not be using the text-to-speech library, this is
  fine.  However, if you are not providing your own implemenation and you
  want to use text-to-speech, you need to install the dev files for
  pulseAudio.  e.g.  apt-get install libpulse-dev or yum install
  pulseaudio-libs-devel.  Currently, no audio implementation will be built
  into this library.


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/js8xfkqhhhsybaiznj21fwylgdlpj9qi-aws-sdk-cpp-1.7.90.drv' failed with exit code 1
error: build of '/nix/store/js8xfkqhhhsybaiznj21fwylgdlpj9qi-aws-sdk-cpp-1.7.90.drv' failed
```

The warning must be unrelated I think.
