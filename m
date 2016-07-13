From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Wed, 13 Jul 2016 13:54:08 +0000
Message-ID: <16752.c232361876@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232361876
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phunehehe: Thanks for the updated PR. I tested it again. This time I cannot complete the build of an example application due to aapt.

In the log inside the IDE, I see repeated messages:

```
Exception in thread "png-cruncher_19" java.lang.RuntimeException: Timed out while waiting for slave aapt process, make sure the aapt execute at /home/bfo/Android/Sdk/build-tools/24.0.0/aapt can run successfully (some anti-virus may block it) or try setting environment variable SLAVE_AAPT_TIMEOUT to a value bigger than 5 seconds
    at com.android.builder.png.AaptProcess.waitForReady(AaptProcess.java:108)
    at com.android.builder.png.QueuedCruncher$1.creation(QueuedCruncher.java:110)
    at com.android.builder.tasks.WorkQueue.run(WorkQueue.java:203)
    at java.lang.Thread.run(Thread.java:745)
```

And trying to run aapt from within the IDE terminal (inside the FHS chroot):

```
android-studio-fhs-env-chrootenv:bfo@mini:~/AndroidStudioProjects/MyApplication$ /home/bfo/Android/Sdk/build-tools/24.0.0/aapt
/home/bfo/Android/Sdk/build-tools/24.0.0/aapt: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```

On the plus side, the setup wizard doesn't complain about mksdcard and it automatically selects the SDK location (/home/bfo/Android/Sdk). Before the test I ran `rm -rf ~/.AndroidStudio2.1/ ~/AndroidStudioProjects/ ~/android-sdk-linux/ ~/Android/ ~/.android/ ~/.gradle/`.
