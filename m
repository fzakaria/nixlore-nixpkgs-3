From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 11 Dec 2020 17:10:58 +0000
Message-ID: <84117.c743316248@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-743316248
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones build seems to fail here:
```
[ 11%] Built target SoundTouch
[ 11%] Building C object externals/opus/CMakeFiles/opus.dir/opus/silk/HP_variable_cutoff.c.o
[ 11%] Building C object externals/mbedtls/library/CMakeFiles/mbedcrypto.dir/pkparse.c.o
In file included from /build/source/src/./common/logging/backend.h:10,
                 from /build/source/src/common/logging/filter.cpp:6:
/build/source/src/./common/file_util.h:60:38: error: wrong number of arguments specified for 'nodiscard' attribute
   60 |     const std::filesystem::path& path);
      |
```

[Looks like](https://github.com/yuzu-emu/yuzu/commit/532983437616e15539b448594a360c138995e282) we need [gcc10](https://gcc.gnu.org/projects/cxx-status.html) (see `nodiscard("with reason")` support) to build this now.
