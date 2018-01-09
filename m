From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: set `ANDROID_EMULATOR_USE_SYSTEM_LIBS`
Date: Tue, 09 Jan 2018 15:38:38 +0000
Message-ID: <33634.c356320179@nixpkgs.nixlore.dev>
In-Reply-To: <33634@nixpkgs.nixlore.dev>
References: <33634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33634#issuecomment-356320179
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for your response!

> mesa store path should not be in LD_LIBRARY_PATH because the libraries should come from /run/opengl-driver/lib (or /run/opengl-driver-32/lib).

Please keep in mind that `android-studio` lives in a chrooted FHS environment (see #16752 for further reference), so I think it's actually valid in this case as Android Studio obviously loves hard-coded paths that need to be fixed using such an approach.

> And mesa does not provide any binaries, so this PR does not seem to have any effect.

The thing is: without this change I receive an error log like this:

```
3:32 PM	Executing tasks: [:app:assembleDebug]

3:32 PM	Emulator: libGL error: unable to load driver: i965_dri.so

3:32 PM	Emulator: libGL error: driver pointer missing

3:32 PM	Emulator: libGL error: failed to load driver: i965

3:32 PM	Emulator: libGL error: unable to load driver: i965_dri.so

3:32 PM	Emulator: libGL error: driver pointer missing

3:32 PM	Emulator: libGL error: failed to load driver: i965

3:32 PM	Emulator: libGL error: unable to load driver: swrast_dri.so

3:32 PM	Emulator: libGL error: failed to load driver: swrast

3:32 PM	Emulator: X Error of failed request:  BadValue (integer parameter out of range for operation)

3:32 PM	Emulator: Major opcode of failed request:  155 (GLX)

3:32 PM	Emulator: Minor opcode of failed request:  24 (X_GLXCreateNewContext)

3:32 PM	Emulator: Value in failed request:  0x0

3:32 PM	Emulator: Serial number of failed request:  64

3:32 PM	Emulator: Current serial number in output stream:  65

3:32 PM	Emulator: emulator: ERROR: Missing initial data partition file: /home/ma27/.android/avd/Nexus_5X_API_27.avd/userdata.img

3:32 PM	Emulator: Process finished with exit code 1

3:32 PM	Gradle build finished with 2 warnings(s) in 6s 378ms
```

When this change is checked out, the emulator starts perfectly fine. However I'm not 100% certain why this works as well and I have some exams this week, so I won't be able to debug this properly (however we could have a look at this on the weekend if possible and I'd also create some reproduction instructions for you that should make it easier to reason about this :))
