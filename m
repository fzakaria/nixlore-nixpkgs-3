From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Tue, 12 Jul 2016 13:46:33 +0000
Message-ID: <16752.c232052047@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232052047
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created an empty project using the wizard. There were some warnings and finally some fatal build errors. Part of the problem was solved by downloading more stuff via Android Studio (it showed what to do). But still the build failed, from the Gradle build log:

```
:app:mergeDebugResources
/home/bfo/Android/Sdk/build-tools/19.1.0/aapt: error while loading shared libraries: libz.so.1: wrong ELF class: ELFCLASS64
/home/bfo/Android/Sdk/build-tools/19.1.0/aapt: error while loading shared libraries: libz.so.1: wrong ELF class: ELFCLASS64
/home/bfo/Android/Sdk/build-tools/19.1.0/aapt: error while loading shared libraries: libz.so.1: wrong ELF class: ELFCLASS64
/home/bfo/Android/Sdk/build-tools/19.1.0/aapt: error while loading shared libraries: libz.so.1: wrong ELF class: ELFCLASS64
/home/bfo/AndroidStudioProjects/MyApplication/app/build/intermediates/exploded-aar/com.android.support/appcompat-v7/23.4.0/res/drawable-ldrtl-hdpi-v17/abc_ic_ab_back_mtrl_am_alpha.png
Error:Error: com.android.ide.common.process.ProcessException: org.gradle.process.internal.ExecException: Process 'command '/home/bfo/Android/Sdk/build-tools/19.1.0/aapt'' finished with non-zero exit value 127
:app:mergeDebugResources FAILED
Error:Execution failed for task ':app:mergeDebugResources'.
> /home/bfo/AndroidStudioProjects/MyApplication/app/build/intermediates/exploded-aar/com.android.support/appcompat-v7/23.4.0/res/drawable-ldrtl-hdpi-v17/abc_ic_ab_back_mtrl_am_alpha.png: Error: com.android.ide.common.process.ProcessException: org.gradle.process.internal.ExecException: Process 'command '/home/bfo/Android/Sdk/build-tools/19.1.0/aapt'' finished with non-zero exit value 127
Information:BUILD FAILED
Information:Total time: 1.606 secs
/home/bfo/Android/Sdk/build-tools/19.1.0/aapt: error while loading shared libraries: libz.so.1: wrong ELF class: ELFCLASS64
/home/bfo/Android/Sdk/build-tools/19.1.0/aapt: error while loading shared libraries: libz.so.1: wrong ELF class: ELFCLASS64
/home/bfo/Android/Sdk/build-tools/19.1.0/aapt: error while loading shared libraries: libz.so.1: wrong ELF class: ELFCLASS64
/home/bfo/Android/Sdk/build-tools/19.1.0/aapt: error while loading shared libraries: libz.so.1: wrong ELF class: ELFCLASS64
Information:2 errors
```

(I'm on x86_64-linux NixOS.)
