From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Sat, 25 Apr 2020 23:33:46 +0000
Message-ID: <84117.r400440759@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#pullrequestreview-400440759
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building and running, but I noticed a few warnings that stood out to me, log: https://gist.github.com/JoshuaFern/aa3a72429b95c5f41d5b6bf21b584a81

System library candidates?
`Boost 1.66.0 or newer not found, falling back to externals`
`unicorn not found, falling back to externals`
`Could NOT find Perl (missing: PERL_EXECUTABLE)`
`Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE)`

I probably need to update:
```
-- Checking for module 'fmt>=6.2.0'
--   Requested 'fmt >= 6.2.0' but version of fmt is 6.1.2
-- fmt 6.2.0 or newer not found, falling back to externals
```

`CMake Warning at CMakeLists.txt:315 (message):
  Clang format not found! Disabling the clang format target`

Could we add jack, pulseaudio, etc.. to the buildInputs to add additional support?
```
-- Looking for include file AudioUnit/AudioUnit.h
-- Looking for include file AudioUnit/AudioUnit.h - not found
-- Looking for include file pulse/pulseaudio.h
-- Looking for include file pulse/pulseaudio.h - not found
-- Looking for include file alsa/asoundlib.h
-- Looking for include file alsa/asoundlib.h - found
-- Looking for include file jack/jack.h
-- Looking for include file jack/jack.h - not found
-- Looking for include file audioclient.h
-- Looking for include file audioclient.h - not found
-- Looking for include files windows.h, mmsystem.h
-- Looking for include files windows.h, mmsystem.h - not found
-- Looking for include file SLES/OpenSLES.h
-- Looking for include file SLES/OpenSLES.h - not found
-- Looking for include file android/log.h
-- Looking for include file android/log.h - not found
-- Looking for include file sndio.h
-- Looking for include file sndio.h - not found
-- Looking for include file kai.h
-- Looking for include file kai.h - not found
```

Most of these are benign.
